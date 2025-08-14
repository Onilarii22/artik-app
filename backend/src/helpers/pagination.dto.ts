import { ApiPropertyOptional } from '@nestjs/swagger';
import { IsEnum, IsOptional, IsString } from 'class-validator';
import { Transform } from 'class-transformer';
import { LogsScope, Role, UserStatus } from '@prisma/client';

export class PaginationDto {
  @ApiPropertyOptional()
  @IsOptional()
  @Transform(({ value }) => +value)
  page?: number;

  @ApiPropertyOptional()
  @Transform(({ value }) => +value)
  @IsOptional()
  limit?: number;

  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  search?: string;

  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  from?: string;

  @ApiPropertyOptional()
  @IsOptional()
  @IsString()
  to?: string;
}

console.log('DEBUG ENUM', UserStatus);

export class PaginationWithStatusDto extends PaginationDto {
  @ApiPropertyOptional({ enum: UserStatus })
  @IsOptional()
  @IsEnum(UserStatus)
  status?: UserStatus;

  @Transform(({ value }) => value.split(','))
  @ApiPropertyOptional({ type: String, isArray: false })
  @IsOptional()
  role?: Role[];
}

console.log('DEBUG ENUM', LogsScope);
export class PaginationWithScopeDto extends PaginationDto {
  @ApiPropertyOptional({ enum: LogsScope })
  @IsOptional()
  @IsEnum(LogsScope)
  scope?: LogsScope;
}
