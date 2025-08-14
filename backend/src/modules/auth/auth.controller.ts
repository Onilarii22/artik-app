import { Body, Controller, Param, Patch, Post, Req } from '@nestjs/common';
import { AuthService } from './auth.service';
import { CreateUserDto } from '../user/dto/create-user.dto';
import {
  EmailDto,
  LoginDto,
  RefreshTokenDto,
  SetPasswordDto,
} from './auth.dto';
import { VerifyOtpDto } from '../otp/otp.dto';
import { LogInfo } from '../../decorators/log.decorator';
import { AppRequest } from '../../helpers/type';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';

@Controller('auth')
@ApiTags('Authentication')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  @Post('register')
  @LogInfo('Inscription utilisateur')
  async register(@Body() data: CreateUserDto) {
    return await this.authService.register(data);
  }

  @Post('login')
  @LogInfo('Connexion utilisateur')
  async login(@Body() data: LoginDto) {
    return await this.authService.login(data);
  }

  @Patch('forgot-password')
  @LogInfo('Mot de passe oublié')
  async forgotPassword(@Body() data: EmailDto, @Req() req: AppRequest) {
    const response = await this.authService.forgotPassword(data.email);
    req.meta!.userId = response.userId;
    return response;
  }

  @Post('refresh')
  @LogInfo("Regénération tokens d'accès")
  async refreshAccessToken(
    @Req() req: AppRequest,
    @Body() data: RefreshTokenDto,
  ) {
    const response = await this.authService.refreshToken(data.refreshToken);

    req.meta!.userId = response.userId;
    return response;
  }

  @Post(':token')
  @LogInfo('Envoi invitation')
  async resendInvitation(@Param('token') token: string) {
    return await this.authService.resendInvitation(token);
  }

  @Post('verify-otp/:token')
  @LogInfo("Vérification otp pour l'inscription")
  async verifyOtpRegister(
    @Param('token') token: string,
    @Body() data: VerifyOtpDto,
  ) {
    return await this.authService.verifyOtpRegister(token, data);
  }

  @Post('set-password/:token')
  @LogInfo('Définition mot de passe')
  async setPassword(
    @Param('token') token: string,
    @Body() data: SetPasswordDto,
  ) {
    return await this.authService.setPassword(token, data);
  }

  @Post('verify-password-otp/:token')
  @LogInfo('Verification OTP pour mot de passe oublié')
  async verifyPasswordToken(
    @Param('token') token: string,
    @Req() req: AppRequest,
    @Body() data: VerifyOtpDto,
  ) {
    const response = await this.authService.verifyOtpPassword(token, data);
    req.meta!.userId = response.userId ?? '';
    return response;
  }

  @Post('resetPassword/:token')
  @LogInfo('Réinitialisation mot de passe')
  @ApiBearerAuth()
  async resetPassword(
    @Param('token') token: string,
    @Req() req: AppRequest,
    @Body() data: SetPasswordDto,
  ) {
    const response = await this.authService.resetPassword(token, data);

    req.meta!.userId = response.userId;

    return response;
  }

  @Post('login/regenerate-otp/:token')
  @LogInfo('Regénération OTP pour login')
  async regenerateOtpLogin(
    @Param('token') token: string,
    @Req() req: AppRequest,
  ) {
    const response = await this.authService.resendOtp(token);
    req.meta!.userId = response.userId ?? '';

    return { message: response.message, token: response.token };
  }

  @Post('forgot-password/regenerate-otp/:token')
  @LogInfo('Regénération OTP pour mot de passe oublié')
  async regenerateOtpPassword(
    @Param('token') token: string,
    @Req() req: AppRequest,
  ) {
    const response = await this.authService.resendOtp(token);

    req.meta!.userId = response.userId ?? '';
    return { message: response.message, token: response.token };
  }
}
