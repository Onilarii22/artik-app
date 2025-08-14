import { NestFactory, Reflector } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import * as basicAuth from 'express-basic-auth';
import { Env } from './helpers/env';
import { LogsInterceptor } from './interceptors/log.interceptor';
import { PrismaService } from './prisma/prisma.service';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  app.enableCors();
  app.useGlobalPipes(new ValidationPipe({ transform: true }));

  const prisma = app.get(PrismaService);
  const reflector = app.get(Reflector);

  app.useGlobalInterceptors(new LogsInterceptor(prisma, reflector));

  app.use(
    ['/api', '/api-json', '/api-yaml'],
    basicAuth({
      users: { [Env.swagger.user]: Env.swagger.pass },
      challenge: true,
    }),
  );

  const config = new DocumentBuilder()
    .setTitle('ARTIK API')
    .setDescription('ARTIK API description')
    .setVersion('1.0')
    .addBearerAuth()
    .build();
  const documentFactory = () => SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api', app, documentFactory);

  await app.listen(process.env.PORT ?? 3100);
}
bootstrap();
