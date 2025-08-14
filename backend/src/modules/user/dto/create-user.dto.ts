import { ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsOptional } from 'class-validator';
import { User } from '../entities/user.entity';
import { PartialType } from '@nestjs/swagger';

export class CreateUserDto extends User {
  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  description: string;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  phone: string;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  npi: string;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  categoryId: string;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  location: string;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  rccm: string;
}

export class UpdateUserDto extends PartialType(CreateUserDto) {}
