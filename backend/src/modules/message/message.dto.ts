import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { MessageType } from '@prisma/client';
import { IsEnum, IsOptional, IsString } from 'class-validator';

export class CreateMessageDto {
  @IsString()
  @ApiProperty()
  senderId: string;

  @IsString()
  @ApiProperty()
  receiverId: string;

  @IsEnum(MessageType)
  @ApiProperty()
  type: MessageType;

  @IsOptional()
  @ApiPropertyOptional()
  text?: string;

  @IsOptional()
  @ApiPropertyOptional()
  imageFileId?: string;

  @IsOptional()
  fileId?: string;
}
