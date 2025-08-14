import { Injectable, UnauthorizedException } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { paginate } from 'nestjs-prisma-pagination';
import { generateToken } from '../../helpers/generateToken.service';
import { PaginationDto } from '../../helpers/pagination.dto';
import { sessionSanitize } from '../../helpers/sanitize.service';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class SessionService {
  constructor(private prisma: PrismaService) {}

  async findAll(args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['metadata'],
    }) as { where: any };

    const where: Prisma.SessionWhereInput = {
      ...query.where,
      expiredAt: { gt: new Date() },
    };

    const count = await this.prisma.session.count({
      where,
    });

    const values = await this.prisma.session.findMany({
      ...query,
      include: { user: true },
      where,
    });
    return { count, values: values.map((it) => sessionSanitize(it)) };
  }

  generateAccessToken() {
    return {
      accessToken: generateToken(),
      accessTokenExpiredAt: new Date(
        new Date().setHours(new Date().getHours() + 1),
      ),
    };
  }

  generateRefreshToken() {
    return {
      refreshToken: generateToken(),
      refreshTokenExpiredAt: new Date(
        new Date().setDate(new Date().getDate() + 1),
      ),
    };
  }

  async create(userId: string) {
    const session = await this.prisma.session.create({
      data: {
        ...this.generateAccessToken(),
        ...this.generateRefreshToken(),
        userId,
        expiredAt: new Date(new Date().setDate(new Date().getDate() + 1)),
      },
      include: { user: true },
    });

    return sessionSanitize(session);
  }

  async me(token: string) {
    const session = await this.findBy({ accessToken: token });
    if (!session) {
      throw new UnauthorizedException('Aucune session de connexion en cours');
    }

    return session;
  }

  async findBy(data: Prisma.SessionWhereInput) {
    const session = await this.prisma.session.findFirst({
      where: { ...data, expiredAt: { gt: new Date() } },
      include: { user: true },
    });

    if (!session) {
      throw new UnauthorizedException('Cette session a expiré');
    }

    return sessionSanitize(session);
  }

  async findByUserId(userId: string) {
    const session = await this.findBy({ userId });
    if (!session) {
      throw new UnauthorizedException('Cette session a expiré');
    }

    return session;
  }

  async update(id: string, data: Prisma.SessionUpdateInput) {
    const session = await this.findBy({ id });
    if (!session) {
      throw new UnauthorizedException('Cette session a expiré');
    }
    return await this.prisma.session.update({
      where: { id },
      data,
    });
  }

  async logout(token: string) {
    const session = await this.prisma.session.findUnique({
      where: { accessToken: token },
    });
    if (!session) throw new UnauthorizedException('Cette session a expiré');

    return await this.prisma.session.update({
      where: { accessToken: token },
      data: {
        expiredAt: new Date(),
        accessTokenExpiredAt: new Date(),
        refreshTokenExpiredAt: new Date(),
      },
    });
  }
}
