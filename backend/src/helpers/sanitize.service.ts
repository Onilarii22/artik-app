import { Session, User } from '@prisma/client';
import { UserLogs, UserSanitized } from './type';

export function userSanitize(value: User): UserSanitized {
  return {
    id: value.id,
    firstname: value.firstname,
    lastname: value.lastname,
    email: value.email,
    phone: value.phone,
    npi: value.npi,
    location: value.location,
    description: value.description,
    rccm: value.rccm,
    role: value.role,
    status: value.status,
    imageFileId: value.imageFileId,
    categoryId: value.categoryId,
    emailVerified: value.emailVerified,
    emailVerifiedAt: value.emailVerifiedAt,
    createdAt: value.createdAt,
    updatedAt: value.updatedAt,
    deletedAt: value.deletedAt,
  };
}

export function excelUsersList(value: UserSanitized) {
  return {
    Nom: value.firstname,
    Prenom: value.lastname,
    Role: value.role,
    Statut: value.status,
  };
}

export function excelLogList(value: UserLogs) {
  return {
    Administrateur: `${value.by?.firstname ?? ''} ${value.by?.lastname ?? ''}`,
    Action: value.action,
    'Date ajout/Modif': `${String(value.createdAt.getDate()).padStart(2, '0')}-${String(value.createdAt.getMonth() + 1).padStart(2, '0')}-${value.createdAt.getFullYear()}`,
  };
}

export function sessionSanitize(value: Session & { user: User }) {
  return {
    accessToken: value.accessToken,
    refreshToken: value.refreshToken,
    accessTokenExpiredAt: value.accessTokenExpiredAt,
    refreshTokenExpiredAt: value.refreshTokenExpiredAt,
    metadata: value.metadata,
    user: userSanitize(value.user),
    createdAt: value.createdAt,
    updatedAt: value.updatedAt,
    expiredAt: value.expiredAt,
    id: value.id,
    userId: value.userId,
  };
}
