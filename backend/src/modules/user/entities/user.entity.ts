import { ApiProperty } from '@nestjs/swagger';
import { Role } from '@prisma/client';
import { IsEnum, IsString } from 'class-validator';

console.log('DEBUG ENUM', Role);
export class User {
  @IsString()
  @ApiProperty()
  firstname: string;

  @IsString()
  @ApiProperty()
  lastname: string;

  @IsString()
  @ApiProperty()
  email: string;

  @IsEnum(Role)
  @ApiProperty({ enum: Role })
  role: Role;
}
