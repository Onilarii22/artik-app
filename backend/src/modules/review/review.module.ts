import { Module } from '@nestjs/common';
import { ReviewService } from './review.service';
import { ReviewController } from './review.controller';
import { PrismaModule } from 'src/prisma/prisma.module';
import { OrderModule } from '../order/order.module';
import { ServiceModule } from '../service/service.module';

@Module({
  imports: [PrismaModule, OrderModule, ServiceModule],
  controllers: [ReviewController],
  providers: [ReviewService],
})
export class ReviewModule {}
