-- DropForeignKey
ALTER TABLE "users" DROP CONSTRAINT "users_categoryId_fkey";

-- AlterTable
ALTER TABLE "users" ALTER COLUMN "categoryId" DROP NOT NULL;

-- AddForeignKey
ALTER TABLE "users" ADD CONSTRAINT "users_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "categories"("id") ON DELETE SET NULL ON UPDATE CASCADE;
