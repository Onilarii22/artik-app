import { CanActivate, ExecutionContext, Injectable } from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { Observable } from 'rxjs';
import { RoleMetadataKey } from '../decorators/role-metadata.decorator';
import { Role } from '@prisma/client';
import { AppRequest } from '../helpers/type';
@Injectable()
export class RoleGuard implements CanActivate {
  constructor(private reflector: Reflector) {}
  canActivate(
    context: ExecutionContext,
  ): boolean | Promise<boolean> | Observable<boolean> {
    const allowedRoles = this.reflector.getAllAndOverride(RoleMetadataKey, [
      context.getHandler(),
      context.getClass(),
    ]) as Role[];
    console.log({ allowedRoles });

    const req = context.switchToHttp().getRequest() as AppRequest;

    console.log({ session: req.session });
    return allowedRoles.includes(req.session!.user.role);
  }
}
