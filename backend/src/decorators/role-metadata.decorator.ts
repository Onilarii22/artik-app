import { SetMetadata } from '@nestjs/common';
import { Role } from '@prisma/client';

export const RoleMetadataKey = 'role-metadata';

export const RoleMetadata = (args: Role[]) =>
  SetMetadata(RoleMetadataKey, args);
