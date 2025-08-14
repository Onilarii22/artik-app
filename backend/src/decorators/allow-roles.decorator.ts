import { applyDecorators, UseGuards } from '@nestjs/common';
import { Role } from '@prisma/client';
import { RoleMetadata } from './role-metadata.decorator';
import { RoleGuard } from '../guards/role.guard';

export const AllowRoles = (args: Role[]) =>
  applyDecorators(RoleMetadata(args), UseGuards(RoleGuard));
