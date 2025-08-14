/*
  Warnings:

  - You are about to drop the column `userOnId` on the `logs` table. All the data in the column will be lost.

*/
-- DropForeignKey
ALTER TABLE "logs" DROP CONSTRAINT "logs_userOnId_fkey";

-- AlterTable
ALTER TABLE "logs" DROP COLUMN "userOnId";
