import {
  BadRequestException,
  ForbiddenException,
  Injectable,
  NotFoundException,
  UnauthorizedException,
} from '@nestjs/common';
import { OtpScopeEnum, Prisma } from '@prisma/client';
import { compare, hash } from 'bcrypt';
import {
  generateOtp,
  generateToken,
} from '../../helpers/generateToken.service';
import { PrismaService } from '../../prisma/prisma.service';
import { Env } from '../../helpers/env';
import { VerifyOtpDto } from './otp.dto';

@Injectable()
export class OtpService {
  constructor(private prisma: PrismaService) {}

  async create(scope: OtpScopeEnum, userId?: string) {
    const clearOtp = generateOtp();

    const otp = await this.prisma.otp.create({
      data: {
        hash: await hash(clearOtp, 10),
        token: generateToken(),
        userId: userId ? userId : null,
        scope,
        expiredAt: new Date(
          new Date().setMinutes(new Date().getMinutes() + 30),
        ), // 30 minutes expiration
      },
    });
    return { otp, clearOtp };
  }

  async regenerateOtp(token: string) {
    const otp = await this.findByToken(token);

    if (!otp) {
      throw new NotFoundException('Token invalide');
    }

    const newOtp = generateOtp();

    const otpUpdated = await this.update(otp?.id, {
      hash: await hash(newOtp, 10),
      token: generateToken(),
      attempt: 0,
      expiredAt: new Date(new Date().setMinutes(new Date().getMinutes() + 5)),
    });

    return { otpUpdated, newOtp };
  }

  async verify(token: string, data: VerifyOtpDto) {
    const otp = await this.findBy({ token });
    console.log('__________OTP_________', otp);

    if (!otp) {
      throw new UnauthorizedException('Cet OTP est invalide!');
    }

    if (otp.attempt === Env.attempt) {
      throw new ForbiddenException(
        'Nombre de tentatives permis dépassé! Faites vous renvoyer un otp',
      );
    }

    if (otp.expiredAt < new Date()) {
      throw new UnauthorizedException('Otp expiré!');
    }

    const otpUp = await this.update(otp.id, { attempt: otp.attempt! + 1 });
    const isOtpCorrect = await compare(data.otp, otpUp.hash);
    if (!isOtpCorrect) {
      throw new UnauthorizedException(
        `Otp incorrect!, nombre d'essai: ${otpUp.attempt}`,
      );
    }

    return otpUp;
  }

  async findBy(data: Prisma.OtpWhereInput) {
    return await this.prisma.otp.findFirst({
      where: { ...data, expiredAt: { gt: new Date() } },
    });
  }

  async findByToken(token: string) {
    return await this.prisma.otp.findFirst({
      where: { token },
      include: { user: true },
    });
  }

  async update(id: string, data: Prisma.OtpUpdateInput) {
    return await this.prisma.otp.update({
      where: { id },
      data,
      include: { user: true },
    });
  }

  async delete(id: string) {
    return await this.prisma.otp.delete({ where: { id } });
  }
}
