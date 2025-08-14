import {
  Controller,
  Post,
  Get,
  Patch,
  Body,
  Param,
  Query,
  Session,
} from '@nestjs/common';
import { MessageService } from './message.service';
import { MessageType } from '@prisma/client';
import { CreateMessageDto } from './message.dto';
import { SessionSanitized } from 'src/helpers/type';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';

@Controller('messages')
@ApiTags('Messages')
@ApiBearerAuth()
export class MessageController {
  constructor(private readonly messageService: MessageService) {}

  // webSocket
  @Post()
  async sendMessage(@Body() data: CreateMessageDto) {
    return this.messageService.sendMessage(data);
  }

  @Get('conversation/:userId')
  async getConversation(
    @Param('userId') userId: string,
    @Session() session: SessionSanitized,
  ) {
    return this.messageService.getConversation(session.userId, userId);
  }

  @Patch(':id/read')
  async markAsRead(@Param('id') id: string, @Body('userId') userId: string) {
    return this.messageService.markAsRead(id, userId);
  }

  @Patch(':id/delete')
  async deleteMessage(@Param('id') id: string, @Body('userId') userId: string) {
    return this.messageService.deleteMessage(id, userId);
  }
}
