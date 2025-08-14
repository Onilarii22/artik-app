import { Logs, Session, User } from '@prisma/client';
import { Request } from 'express';

export type UserSanitized = Omit<
  User,
  | 'password'
  | 'resetPasswordTokenExpiredAt'
  | 'resetPasswordToken'
  | 'clientId'
  | 'setPasswordToken'
  | 'setPasswordTokenExpiredAt'
>;

export type SessionSanitized = Omit<
  Session,
  'accessTokenExpiredAt' | 'refreshTokenExpiredAt'
> & { user: UserSanitized };

export type UserLogs = Logs & { by: User | null };

export type AppRequest = Request & {
  session?: SessionSanitized;
  meta?: {
    scope?: 'AUTH' | 'USERS' | 'DEFAULT';
    userId?: string;
  };
};
