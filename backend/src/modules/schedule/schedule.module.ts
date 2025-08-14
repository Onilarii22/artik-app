import { Module } from '@nestjs/common';
import { ScheduleService } from './schedule.service';
import { ScheduleController } from './schedule.controller';
import { PrismaModule } from 'src/prisma/prisma.module';
import { ScheduleCron } from './schedule.cron';
import { ScheduleModule as NestScheduleModule } from '@nestjs/schedule';

@Module({
  imports: [PrismaModule, NestScheduleModule.forRoot()],
  controllers: [ScheduleController],
  providers: [ScheduleService, ScheduleCron],
})
export class ScheduleModule {}
