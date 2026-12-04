import helmet from 'helmet';
import { ValidationPipe } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';
import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module.js';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);
  app.enableCors({
    origin: process.env.FRONTEND_API_URL
  });
  app.use(helmet({
    crossOriginResourcePolicy: false
  }));

  app.setGlobalPrefix('api/v1');
  app.useGlobalPipes(new ValidationPipe({ disableErrorMessages: false }));
  const config = new DocumentBuilder()
    .setTitle('API for the users DentArt')
    .setDescription(
      'A REST API using Nestjs to create CRUD operations on DentArt table',
    )
    .setVersion('1.0')
    .addBearerAuth(
      {
        type: 'http',
        scheme: 'bearer',
        bearerFormat: 'JWT',
        name: 'Authorization',
        description: 'Enter JWT Token',
        in: 'header',
      },
      'access-token',
    )
    .addSecurityRequirements('access-token')
    .addTag('Clinica Dental')
    .build();

  const document = SwaggerModule.createDocument(app, config);
  SwaggerModule.setup('api', app, document);
  await app.listen(process.env.PORT ?? 5000);
}
await bootstrap();
