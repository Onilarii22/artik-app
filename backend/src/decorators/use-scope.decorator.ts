import { SetMetadata } from '@nestjs/common';
import { LogsScope } from '@prisma/client';

export const LOG_SCOPE_KEY = 'log-scope-key';

export const UseScope = (scope: LogsScope) => SetMetadata(LOG_SCOPE_KEY, scope);
