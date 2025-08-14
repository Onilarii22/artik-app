import {
  MiddlewareConsumer,
  Module,
  NestModule,
  RequestMethod,
} from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { AuthModule } from './modules/auth/auth.module';
import { SessionModule } from './modules/session/session.module';
import { OtpModule } from './modules/otp/otp.module';
import { PrismaModule } from './prisma/prisma.module';
import { UserModule } from './modules/user/user.module';
import { CategoryModule } from './modules/category/category.module';
import { ServiceModule } from './modules/service/service.module';
import { AuthMiddleware } from './middleware/auth.middleware';
import { ScheduleModule } from './modules/schedule/schedule.module';
import { WishlistModule } from './modules/wishlist/wishlist.module';
import { MessageModule } from './modules/message/message.module';
import { ReviewModule } from './modules/review/review.module';
import { OrderModule } from './modules/order/order.module';

@Module({
  imports: [
    AuthModule,
    SessionModule,
    OtpModule,
    PrismaModule,
    UserModule,
    CategoryModule,
    ServiceModule,
    ScheduleModule,
    WishlistModule,
    MessageModule,
    ReviewModule,
    OrderModule,
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule implements NestModule {
  configure(consumer: MiddlewareConsumer) {
    consumer
      .apply(AuthMiddleware)
      .exclude(
        { path: '/auth/register', method: RequestMethod.POST },
        {
          path: '/auth/login',
          method: RequestMethod.POST,
        },
        { path: '/auth/forgot-password', method: RequestMethod.PATCH },
        { path: '/auth/refresh', method: RequestMethod.POST },
        { path: '/auth/:token', method: RequestMethod.POST },
        { path: '/auth/verify-otp/:token', method: RequestMethod.POST },
        { path: '/auth/set-password/:token', method: RequestMethod.POST },
        {
          path: '/auth/verify-password-otp/:token',
          method: RequestMethod.POST,
        },
        {
          path: '/auth/login/regenerate-otp/:token',
          method: RequestMethod.POST,
        },
        {
          path: '/auth/resetPassword/:token',
          method: RequestMethod.POST,
        },
        {
          path: '/categories',
          method: RequestMethod.GET,
        },
      )
      .forRoutes('*');
  }
}
