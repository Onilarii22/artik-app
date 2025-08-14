import { Injectable } from '@nestjs/common';
import { CreateScheduleDto } from './dto/create-schedule.dto';
import { Prisma, Role } from '@prisma/client';
import { PrismaService } from 'src/prisma/prisma.service';
import { paginate } from 'nestjs-prisma-pagination';
import { PaginationDto } from 'src/helpers/pagination.dto';
import { UserService } from '../user/user.service';
import { formatDate } from 'src/helpers/date';

export class Mutex {
  private static locks = new Map<string, string>();

  static async startSession(name: string, cb: () => Promise<void> | void) {
    if (Mutex.locks.get(name)) {
      return;
    }
    Mutex.locks.set(name, name);
    await cb();
    Mutex.locks.delete(name);
  }
}

@Injectable()
export class ScheduleService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateScheduleDto, clientId: string) {
    return await this.prisma.schedule.create({ data: { ...data, clientId } });
  }

  async findAll(args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: [
        'updatedAt',
        'service.name',
        'client.firstname',
        'client.lastname',
        'artisan.firstname',
        'artisan.lastname',
      ],
    });

    const where: Prisma.ScheduleWhereInput = {
      ...query.where,
      deletedAt: null,
    };
    console.log({ where });

    const count = await this.prisma.schedule.count({
      where,
    });

    const values = await this.prisma.schedule.findMany({
      ...query,
      where,
    });

    return { count, values };
  }

  async findBy(data: Prisma.ScheduleWhereInput) {
    return await this.prisma.schedule.findFirst({
      where: data,
      include: {
        client: { select: { firstname: true, lastname: true, role: true } },
        artisan: {
          include: { category: { select: { name: true } } },
        },
        service: { select: { name: true } },
      },
    });
  }

  async update(id: string, data: Prisma.ScheduleUpdateInput) {
    return await this.prisma.schedule.update({ where: { id }, data });
  }

  async remove(id: string) {
    return await this.prisma.schedule.update({
      where: { id, deletedAt: null },
      data: { deletedAt: new Date() },
    });
  }

  async sendReminder(userId: string) {
    const schedule = await this.findBy({ clientId: userId });

    if (schedule?.client.role === Role.CLIENT) {
      console.log(
        `Votre rendez-vous avec ${schedule.artisan.firstname} pour ${schedule.service.name} est à ${formatDate(schedule.date!)}`,
      );
      return {
        message: `Votre rendez-vous avec ${schedule.artisan.firstname} pour ${schedule.service.name} est à ${formatDate(schedule.date!)}`,
      };
    }
    if (schedule?.client.role === Role.ARTISAN) {
      return {
        message: `Votre rendez-vous avec ${schedule.client.firstname} pour ${schedule.service.name} est à ${formatDate(schedule.date!)}`,
      };
    }

    return { messsage: 'Schedule processing' };
  }
}
