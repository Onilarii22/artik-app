import { Injectable, Logger } from '@nestjs/common';
import { PrismaService } from 'src/prisma/prisma.service';
import { ScheduleService } from './schedule.service';
import { Cron, CronExpression } from '@nestjs/schedule';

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
export class ScheduleCron {
  private logger = new Logger(ScheduleCron.name);

  constructor(
    private readonly scheduleService: ScheduleService,
    private readonly prisma: PrismaService,
  ) {}

  @Cron(CronExpression.EVERY_MINUTE)
  async handlePendingTransactions() {
    this.logger.log('handleSchedule');
    Mutex.startSession('handleSchedule', async () => {
      const schedules = await this.prisma.schedule.findMany({
        where: {
          date: {
            lt: new Date(new Date().setMinutes(new Date().getHours() - 1)),
          },
        },
      });
      console.log({ schedules });
      for (const schedule of schedules) {
        if (schedule) {
          try {
            await this.scheduleService.sendReminder(schedule.clientId);
            console.log({ message: 'ertyuioikjhgfdxscfgh' });
          } catch (error) {
            console.log({ error });
          }
        }
      }
      this.logger.log(`handleSchedule ${schedules.length} send`);
    });
  }
}
