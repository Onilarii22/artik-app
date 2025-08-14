-- AlterTable
ALTER TABLE "users" ADD COLUMN     "setPasswordToken" TEXT,
ADD COLUMN     "setPasswordTokenExpiredAt" TIMESTAMP(3);
