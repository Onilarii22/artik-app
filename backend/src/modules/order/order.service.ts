import { Injectable, NotFoundException } from '@nestjs/common';
import { CreateOrderDto } from './dto/create-order.dto';
import { UpdateOrderDto } from './dto/update-order.dto';
import { Prisma } from '@prisma/client';
import { PrismaService } from 'src/prisma/prisma.service';
import { PaginationDto } from 'src/helpers/pagination.dto';
import { paginate } from 'nestjs-prisma-pagination';

@Injectable()
export class OrderService {
  constructor(private prisma: PrismaService) {}
  create(createOrderDto: CreateOrderDto) {
    return 'This action adds a new order';
  }

  async findAll(args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: [
        'firstname',
        'lastname',
        'email',
        // 'services.name',
        'category.name',
      ],
    });

    const where: Prisma.OrderWhereInput = {
      ...query.where,
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.order.count({
      where,
    });

    const values = await this.prisma.order.findMany({
      ...query,
      where,
    });

    return { count, values };
  }

  async findAllById(id: string, args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['service.name', 'user.firstname', 'user.lastname'],
    });

    const where: Prisma.OrderWhereInput = {
      ...query.where,
      //OR: [{service.a}],
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.order.count({
      where,
    });

    const values = await this.prisma.order.findMany({
      ...query,
      where,
      include: {
        service: {
          include: { artisan: { select: { firstname: true, lastname: true } } },
        },
        user: { select: { firstname: true, lastname: true } },
      },
    });

    return { count, values };
  }

  async findById(id: string) {
    const order = await this.prisma.order.findFirst({ where: { id } });

    if (!order) {
      throw new NotFoundException('Order not found');
    }

    return order;
  }
  async findBy(data: Prisma.OrderWhereInput) {
    const order = await this.prisma.order.findFirst({ where: data });

    if (!order) {
      throw new NotFoundException('Order not found');
    }

    return order;
  }

  update(id: string, data: UpdateOrderDto) {
    return `This action updates a #${id} order`;
  }

  remove(id: string) {
    return `This action removes a #${id} order`;
  }
}
