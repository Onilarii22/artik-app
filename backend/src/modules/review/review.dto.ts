import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsInt, IsOptional, IsString, Min, Max } from 'class-validator';

export class CreateReviewDto {
  @IsInt()
  @ApiProperty()
  @Min(1)
  @Max(5)
  rating: number;

  @IsString()
  @ApiPropertyOptional()
  @IsOptional()
  comment?: string;

  @IsString()
  @ApiProperty()
  serviceId: string; // ID du service concerné
}
