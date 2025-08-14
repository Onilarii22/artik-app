/*
  Warnings:

  - You are about to drop the column `phoneVerificationToken` on the `users` table. All the data in the column will be lost.
  - You are about to drop the column `phoneVerificationTokenExpiredAt` on the `users` table. All the data in the column will be lost.
  - You are about to drop the column `phoneVerifiedAt` on the `users` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "users" DROP COLUMN "phoneVerificationToken",
DROP COLUMN "phoneVerificationTokenExpiredAt",
DROP COLUMN "phoneVerifiedAt",
ADD COLUMN     "emailVerified" BOOLEAN,
ADD COLUMN     "emailVerifiedAt" TIMESTAMP(3);
