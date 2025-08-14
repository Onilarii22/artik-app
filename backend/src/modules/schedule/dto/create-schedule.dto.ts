import { BadRequestException } from '@nestjs/common';
import { ApiProperty, PartialType } from '@nestjs/swagger';
import { Transform } from 'class-transformer';
import { IsString } from 'class-validator';

export class CreateScheduleDto {
  @Transform(({ value }) => {
    if (isNaN(new Date(value).getTime())) {
      throw new BadRequestException('to must be an isostring date');
    }
    return new Date(value);
  })
  @ApiProperty({ type: 'string', example: new Date().toISOString() })
  date: Date;

  @IsString()
  @ApiProperty()
  artisanId: string;

  @IsString()
  @ApiProperty()
  serviceId: string;
}

export class UpdateScheduleDto extends PartialType(CreateScheduleDto) {}
