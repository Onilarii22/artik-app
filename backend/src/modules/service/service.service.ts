import {
  BadRequestException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { CreateServiceDto } from './dto/create-service.dto';
import { PrismaService } from '../../prisma/prisma.service';
import { Prisma } from '@prisma/client';
import { PaginationDto } from '../../helpers/pagination.dto';
import { paginate } from 'nestjs-prisma-pagination';

@Injectable()
export class ServiceService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateServiceDto, artisanId: string) {
    const service = await this.prisma.service.findFirst({
      where: {
        name: data.name,
        AND: [{ artisanId }, { categoryId: data.categoryId }],
      },
    });

    if (service) {
      throw new BadRequestException('Ce service existe déjà!');
    }

    return await this.prisma.service.create({ data: { ...data, artisanId } });
  }

  async findById(id: string) {
    return await this.prisma.service.findUnique({ where: { id } });
  }

  async findBy(data: Prisma.ServiceWhereInput) {
    const service = await this.prisma.service.findFirst({ where: data });
    if (!service) {
      throw new NotFoundException('services not found');
    }

    return { service };
  }

  async findAll(args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['name'],
    });

    const where: Prisma.ServiceWhereInput = {
      ...query.where,
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.service.count({
      where,
    });

    const values = await this.prisma.service.findMany({
      ...query,
      where,
      include: {
        category: { select: { name: true } },
        artisan: { select: { firstname: true, lastname: true } },
      },
    });

    return { count, values };
  }

  async findAllServicesByArtisan(artisanId: string, args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['name'],
    });

    const where: Prisma.ServiceWhereInput = {
      ...query.where,
      artisanId,
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.service.count({
      where,
    });

    const values = await this.prisma.service.findMany({
      ...query,
      where,
      include: {
        category: true,
      },
    });

    return { count, values };
  }

  // faire une route pour récupérer les services d'un artisan

  async update(id: string, data: Prisma.ServiceUpdateInput) {
    return await this.prisma.service.update({ where: { id }, data });
  }

  async remove(id: string) {
    return await this.update(id, { deletedAt: new Date() });
  }
}
