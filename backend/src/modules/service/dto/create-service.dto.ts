import { ApiProperty } from '@nestjs/swagger';
import { Transform } from 'class-transformer';
import { IsNumber, IsString } from 'class-validator';

export class CreateServiceDto {
  @IsString()
  @ApiProperty()
  name: string;

  @Transform(({ value }) => +value)
  @ApiProperty()
  price: number;

  @Transform(({ value }) => +value)
  @ApiProperty()
  discount: number;

  @IsString()
  @ApiProperty()
  categoryId: string;
}
