import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsEmail, IsOptional, IsPhoneNumber, IsString } from 'class-validator';

export class LoginDto {
  @ApiProperty()
  @IsEmail()
  @IsOptional()
  email: string;

  @ApiProperty()
  @IsString()
  password: string;
}

export class SetPasswordDto {
  @ApiProperty()
  @IsString()
  password: string;
}

export class ResetPasswordDto {
  @ApiProperty()
  @IsString()
  password: string;
}

export class RefreshTokenDto {
  @ApiProperty()
  @IsString()
  refreshToken: string;
}

export class EmailDto {
  @ApiProperty()
  @IsEmail()
  email: string;
}
