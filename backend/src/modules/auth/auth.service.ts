import {
  BadRequestException,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';
import { compare, hash } from 'bcrypt';
import { SessionService } from '../session/session.service';
import { OtpService } from '../otp/otp.service';
import { SetPasswordDto, LoginDto } from './auth.dto';
import { VerifyOtpDto } from '../otp/otp.dto';
import { UserService } from '../user/user.service';
import { CreateUserDto } from '../user/dto/create-user.dto';
import { generateToken } from '../../helpers/generateToken.service';
import { OtpScopeEnum, UserStatus } from '@prisma/client';
import {
  CreateEmail,
  sendEmail,
} from '../../helpers/notification/email-sender';

@Injectable()
export class AuthService {
  constructor(
    private userService: UserService,
    private sessionService: SessionService,
    private otpService: OtpService,
  ) {}

  async register(data: CreateUserDto) {
    const user = await this.userService.create(data);
    //renseigner userId dans la création de l'otp
    const { otp, clearOtp } = await this.otpService.create(
      OtpScopeEnum.AUTH_REGISTER,
      user.id,
    );
    console.log({ token: otp.token });

    const emailPayload: CreateEmail = {
      to: user.email,
      subject: 'Bienvenue sur Artik',
      template: 'invitation',
      data: {
        firstname: user.firstname,
        otp: clearOtp,
      },
    };

    console.log({
      user,
    });

    await sendEmail(emailPayload);

    return { userId: user.id, token: otp.token };
  }

  async resendInvitation(token: string) {
    const { otpUpdated, newOtp } = await this.otpService.regenerateOtp(token);

    console.log({ otpUpdated });

    const emailPayload: CreateEmail = {
      to: otpUpdated.user!.email,
      subject: 'Bienvenue sur Artik',
      template: 'invitation',
      data: {
        token,
        firstname: otpUpdated.user!.firstname,
        otp: newOtp,
      },
    };

    await sendEmail(emailPayload);

    return { userId: otpUpdated.userId, token };
  }

  async verifyOtpRegister(token: string, data: VerifyOtpDto) {
    const otp = await this.otpService.verify(token, data);

    if (!otp) {
      throw new BadRequestException('Token incorrect!');
    }

    const setPasswordToken = generateToken();

    await this.userService.update(otp.userId!, {
      emailVerifiedAt: new Date(),
      emailVerified: true,
      setPasswordToken,
      setPasswordTokenExpiredAt: new Date(
        new Date().setMinutes(new Date().getMinutes() + 5),
      ),
    });

    return {
      userId: otp.userId,
      token: setPasswordToken,
      attempt: otp.attempt,
    };
  }

  async setPassword(token: string, data: SetPasswordDto) {
    const user = await this.userService.findBy({
      setPasswordToken: token,
      setPasswordTokenExpiredAt: { gt: new Date() },
    });

    if (!user) {
      throw new UnauthorizedException('Token invalid');
    }

    if (!user.emailVerified) {
      throw new UnauthorizedException(
        "Vous n'avez pas encore vérifié votre mail",
      );
    }

    const userUp = await this.userService.update(user.id, {
      setPasswordToken: null,
      setPasswordTokenExpiredAt: new Date(),
      password: await hash(data.password, 10),
      status: UserStatus.ACTIVE,
    });

    return { role: userUp.role };
  }

  async login(data: LoginDto) {
    const user = await this.userService.findBy({ email: data.email });

    if (!user) {
      throw new NotFoundException("Cet utilisateur n'est pas encore inscrit");
    }

    if (user.status !== UserStatus.ACTIVE) {
      throw new UnauthorizedException("Ce compte n'est pas actif");
    }

    if (user.deletedAt) {
      throw new UnauthorizedException('Ce compte a été supprimé');
    }

    const isPwdCorrect = await compare(data.password, user.password!);

    if (!isPwdCorrect) {
      throw new UnauthorizedException('Identifiants incorrect');
    }

    const session = await this.sessionService.create(user.id);

    return {
      accesToken: session.accessToken,
      refreshToken: session.refreshToken,
      userId: user.id!,
      role: user.role,
    };
  }

  async forgotPassword(email: string) {
    const user = await this.userService.findBy({
      email,
      status: UserStatus.ACTIVE,
    });

    if (!user) {
      throw new NotFoundException('Email incorrect');
    }

    const { otp, clearOtp } = await this.otpService.create(
      OtpScopeEnum.AUTH_FORGOT_PASSWORD,
      user.id,
    );

    console.log(`otp: ${clearOtp}`);

    const emailPayload: CreateEmail = {
      to: user.email,
      subject: 'Réinitialisez votre mot de passe',
      template: 'forgot-passsword',
      data: {
        token: otp.token,
        firstname: user.firstname,
        otp: clearOtp,
      },
    };

    await sendEmail(emailPayload);

    return { userId: user.id, token: otp.token };
  }

  async verifyOtpPassword(token: string, data: VerifyOtpDto) {
    const otp = await this.otpService.verify(token, data);

    if (!otp) {
      throw new BadRequestException('Token incorrect!');
    }

    const resetPasswordToken = generateToken();

    await this.userService.update(otp.userId!, {
      resetPasswordToken,
      resetPasswordTokenExpiredAt: new Date(
        new Date().setMinutes(new Date().getMinutes() + 5),
      ),
    });

    return {
      userId: otp.userId,
      token: resetPasswordToken,
      attempt: otp.attempt,
    };
  }

  async resetPassword(token: string, data: SetPasswordDto) {
    const user = await this.userService.findBy({ resetPasswordToken: token });

    if (!user) {
      throw new UnauthorizedException('Token invalid!');
    }
    await this.userService.update(user.id, {
      password: await hash(data.password, 10),
      resetPasswordToken: null,
      resetPasswordTokenExpiredAt: null,
    });

    return { userId: user.id, message: 'Password reset succefully' };
  }

  async refreshToken(refreshToken: string) {
    const session = await this.sessionService.findBy({ refreshToken });

    if (!session) {
      throw new UnauthorizedException('Session expirée');
    }

    if (session.refreshTokenExpiredAt <= new Date()) {
      throw new UnauthorizedException('Token invalide ou expiré!');
    }

    const updatedSession = await this.sessionService.update(session.id, {
      ...this.sessionService.generateAccessToken(),
      ...this.sessionService.generateRefreshToken(),
    });

    return {
      accessToken: updatedSession.accessToken,
      refreshToken: updatedSession.refreshToken,
      userId: session.userId,
    };
  }

  async resendOtp(token: string) {
    const { otpUpdated, newOtp } = await this.otpService.regenerateOtp(token);

    const emailPayload: CreateEmail = {
      to: otpUpdated.user!.email,
      subject: "Renvoi d'OTP",
      template: 'otp-resent',
      data: {
        token: otpUpdated.token,
        firstname: otpUpdated.user!.firstname,
        otp: newOtp,
      },
    };

    await sendEmail(emailPayload);

    return {
      message: 'OTP regénérer avec succès',
      token: otpUpdated.token,
      userId: otpUpdated.userId,
    };
  }
}
