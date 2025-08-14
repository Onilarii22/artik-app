import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  Session,
  Query,
} from '@nestjs/common';
import { ScheduleService } from './schedule.service';
import {
  CreateScheduleDto,
  UpdateScheduleDto,
} from './dto/create-schedule.dto';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { SessionSanitized } from 'src/helpers/type';
import { PaginationDto } from 'src/helpers/pagination.dto';

@Controller('schedule')
@ApiTags('Schedules')
@ApiBearerAuth()
export class ScheduleController {
  constructor(private readonly scheduleService: ScheduleService) {}

  @Post()
  async create(
    @Body() createScheduleDto: CreateScheduleDto,
    @Session() session: SessionSanitized,
  ) {
    return await this.scheduleService.create(createScheduleDto, session.userId);
  }

  @Get()
  async findAll(@Query() args: PaginationDto) {
    return await this.scheduleService.findAll(args);
  }

  @Get(':id')
  async findOne(@Param('id') id: string) {
    return await this.scheduleService.findBy({ id });
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateScheduleDto: UpdateScheduleDto,
  ) {
    return await this.scheduleService.update(id, updateScheduleDto);
  }

  @Delete(':id')
  async remove(@Param('id') id: string) {
    return await this.scheduleService.remove(id);
  }
}
