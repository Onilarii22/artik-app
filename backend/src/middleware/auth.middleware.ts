import {
  Injectable,
  NestMiddleware,
  UnauthorizedException,
} from '@nestjs/common';
import { Response } from 'express';
import { SessionService } from '../modules/session/session.service';
import { Role } from '@prisma/client';
import { AppRequest } from '../helpers/type';

@Injectable()
export class AuthMiddleware implements NestMiddleware {
  constructor(private sessionService: SessionService) {}

  async use(req: AppRequest, res: Response, next: () => void) {
    if (!req.headers.authorization) {
      throw new UnauthorizedException();
    }
    const [type, token] = req.headers.authorization.split(' ');
    if (type !== 'Bearer' || !token) {
      throw new UnauthorizedException();
    }
    const session = await this.sessionService.me(token);
    req.session = session;
    next();
  }
}

export const allRoles: Role[] = [Role.SUPERADMIN, Role.ARTISAN, Role.CLIENT];
