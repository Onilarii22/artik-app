/*
  Warnings:

  - You are about to drop the column `description` on the `services` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "services" DROP COLUMN "description";

-- AlterTable
ALTER TABLE "users" ADD COLUMN     "description" TEXT;
