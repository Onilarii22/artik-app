-- CreateEnum
CREATE TYPE "LogsScope" AS ENUM ('AUTH', 'USERS', 'DEFAULT');

-- CreateEnum
CREATE TYPE "UserStatus" AS ENUM ('IN_PROGRESS', 'ACTIVE', 'INACTIVE');

-- AlterTable
ALTER TABLE "users" ADD COLUMN     "status" "UserStatus" NOT NULL DEFAULT 'IN_PROGRESS';

-- CreateTable
CREATE TABLE "logs" (
    "id" TEXT NOT NULL,
    "ip" TEXT NOT NULL,
    "action" TEXT NOT NULL,
    "url" TEXT NOT NULL,
    "method" TEXT NOT NULL,
    "scope" "LogsScope" NOT NULL DEFAULT 'DEFAULT',
    "query" JSONB,
    "params" JSONB,
    "body" JSONB,
    "slipReference" TEXT,
    "userOnId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "userId" TEXT,

    CONSTRAINT "logs_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "logs" ADD CONSTRAINT "logs_userOnId_fkey" FOREIGN KEY ("userOnId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "logs" ADD CONSTRAINT "logs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;
