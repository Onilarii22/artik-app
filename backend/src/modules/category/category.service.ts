import { BadRequestException, Injectable } from '@nestjs/common';
import { CreateCategoryDto } from './dto/create-category.dto';
import { PrismaService } from '../../prisma/prisma.service';
import { Prisma } from '@prisma/client';
import { PaginationDto } from '../../helpers/pagination.dto';
import { paginate } from 'nestjs-prisma-pagination';

@Injectable()
export class CategoryService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateCategoryDto) {
    const category = await this.prisma.category.findFirst({
      where: { name: data.name },
    });

    if (category) {
      throw new BadRequestException('This category already exist');
    }
    return await this.prisma.category.create({ data });
  }

  async findById(id: string) {
    return await this.prisma.category.findUnique({
      where: { id },
      include: { services: { include: { artisan: true } } },
    });
  }

  async findBy(data: Prisma.CategoryWhereInput) {
    return await this.prisma.category.findFirst({ where: data });
  }

  async findAll(args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['name'],
    });

    const where: Prisma.CategoryWhereInput = {
      ...query.where,
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.category.count({
      where,
    });

    const values = await this.prisma.category.findMany({
      ...query,
      where,
    });

    return { count, values };
  }

  async update(id: string, data: Prisma.CategoryUpdateInput) {
    return await this.prisma.category.update({ where: { id }, data });
  }

  async remove(id: string) {
    return await this.update(id, { deletedAt: new Date() });
  }
}
