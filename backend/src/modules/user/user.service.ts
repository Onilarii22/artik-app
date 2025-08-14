import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { CreateUserDto } from './dto/create-user.dto';
import { PrismaService } from '../../prisma/prisma.service';
import { Prisma, Role } from '@prisma/client';
import { PaginationWithStatusDto } from '../../helpers/pagination.dto';
import { getSafeMsisdn } from '../../helpers/msisdn-safe';
import { userSanitize } from '../../helpers/sanitize.service';
import { paginate } from 'nestjs-prisma-pagination';

@Injectable()
export class UserService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateUserDto) {
    if (data.email) {
      const user = await this.findBy({ email: data.email });
      if (user) {
        throw new ConflictException('Cet email existe déjà');
      }
    }

    const userByPhone = await this.findBy({ phone: data.phone });
    if (data.phone && userByPhone) {
      throw new ConflictException('Ce numéro existe déjà');
    }

    const userCreated = await this.prisma.user.create({
      data: {
        ...data,
        phone: getSafeMsisdn(data.phone),
      },
    });

    return userSanitize(userCreated);
  }

  async findById(id: string) {
    return await this.prisma.user.findUnique({ where: { id } });
  }

  async findBy(data: Prisma.UserWhereInput) {
    return await this.prisma.user.findFirst({ where: data });
  }

  async findAll(args?: PaginationWithStatusDto) {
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

    const where: Prisma.UserWhereInput = {
      ...query.where,
      deletedAt: null,
      ...(args?.status ? { status: args.status } : {}),
      ...(args?.role
        ? {
            role: Array.isArray(args.role) ? { in: args.role } : args.role,
          }
        : {}),
    };
    console.log({ where });

    const count = await this.prisma.user.count({
      where,
    });

    const values = await this.prisma.user.findMany({
      ...query,
      where,
    });

    return { count, values: values.map((it) => userSanitize(it)) };
  }

  async update(id: string, data: Prisma.UserUpdateInput) {
    return await this.prisma.user.update({ where: { id }, data });
  }

  async softDelete(id: string) {
    return await this.update(id, { deletedAt: new Date() });
  }
}
