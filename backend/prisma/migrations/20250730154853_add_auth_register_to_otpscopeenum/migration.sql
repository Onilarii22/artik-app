/*
  Warnings:

  - The values [VALIDATION_AGENT_SLIP,CASH_PAYMENT] on the enum `OtpScopeEnum` will be removed. If these variants are still used in the database, this will fail.

*/
-- AlterEnum
BEGIN;
CREATE TYPE "OtpScopeEnum_new" AS ENUM ('AUTH_LOGIN', 'AUTH_FORGOT_PASSWORD', 'AUTH_REGISTER');
ALTER TABLE "otps" ALTER COLUMN "scope" DROP DEFAULT;
ALTER TABLE "otps" ALTER COLUMN "scope" TYPE "OtpScopeEnum_new" USING ("scope"::text::"OtpScopeEnum_new");
ALTER TYPE "OtpScopeEnum" RENAME TO "OtpScopeEnum_old";
ALTER TYPE "OtpScopeEnum_new" RENAME TO "OtpScopeEnum";
DROP TYPE "OtpScopeEnum_old";
ALTER TABLE "otps" ALTER COLUMN "scope" SET DEFAULT 'AUTH_LOGIN';
COMMIT;
