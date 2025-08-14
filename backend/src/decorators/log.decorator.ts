import { SetMetadata } from '@nestjs/common';

export const LOG_INFO_METADATA_KEY = 'http-log-action-name';

export const LogInfo = (description: string) =>
  SetMetadata(LOG_INFO_METADATA_KEY, description);
