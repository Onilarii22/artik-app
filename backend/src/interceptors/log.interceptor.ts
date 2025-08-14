import {
  CallHandler,
  ExecutionContext,
  Injectable,
  Logger,
  NestInterceptor,
} from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { map, Observable } from 'rxjs';
import { LOG_INFO_METADATA_KEY } from '../decorators/log.decorator';
import { LOG_SCOPE_KEY } from '../decorators/use-scope.decorator';
import { AppRequest } from '../helpers/type';
import { PrismaService } from '../prisma/prisma.service';
import { LogsScope } from '@prisma/client';

@Injectable()
export class LogsInterceptor implements NestInterceptor {
  private logger = new Logger(LogsInterceptor.name);

  constructor(
    private prisma: PrismaService,
    private reflector: Reflector,
  ) {}

  intercept(context: ExecutionContext, next: CallHandler): Observable<any> {
    const req = context.switchToHttp().getRequest() as AppRequest;

    req.meta = {};

    //this.logger.log('before request');

    return next.handle().pipe(
      map((data: any) => {
        const action = this.reflector.get(
          LOG_INFO_METADATA_KEY,
          context.getHandler(),
        );

        const scope = this.reflector.getAllAndOverride(LOG_SCOPE_KEY, [
          context.getHandler(),
          context.getClass(),
        ]);

        //this.logger.log({ scope });

        //console.log({ query: req.query });

        if (action) {
          this.logger.log({ action });

          this.prisma.logs
            .create({
              data: {
                action: action ?? 'Action inconnue',
                method: req.method,
                url: req.url,
                userId: req.session?.userId ?? req.meta?.userId ?? null,
                query: req.query,
                params: req.params,
                body: req.body,
                ip: req.ip ?? req.headers.origin ?? '-',
                scope: scope ?? LogsScope.DEFAULT,
              },
            })
            .catch((e) => {
              this.logger.error(e);
            });
        }
        return data;
      }),
    );
  }
}
