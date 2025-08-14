import { BadRequestException, Injectable } from '@nestjs/common';
import { Prisma, Role } from '@prisma/client';
import { paginate } from 'nestjs-prisma-pagination';
import { PaginationDto } from 'src/helpers/pagination.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import { UserService } from '../user/user.service';
import { userSanitize } from 'src/helpers/sanitize.service';

@Injectable()
export class WishlistService {
  constructor(
    private prisma: PrismaService,
    private userService: UserService,
  ) {}

  async wishlist(ownerId: string, args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: [
        'guest.firstname',
        'guest.lastname',
        'guest.email',
        'guest.category.name',
        'owner.firstname',
        'owner.lastname',
        'owner.email',
        'owner.category.name',
      ],
    });

    const where: Prisma.WishlistWhereInput = {
      ...query.where,
      deletedAt: null,
      ownerId,
    };

    const count = await this.prisma.wishlist.count({
      where,
    });

    const values = await this.prisma.wishlist.findMany({
      ...query,
      where,
      include: {
        owner: { select: { firstname: true, lastname: true } },
        guest: {
          select: { firstname: true, lastname: true },
          include: { category: { select: { name: true } } },
        },
      },
    });

    return { count, values };
  }

  async addToWishlist(guestId: string, ownerId: string) {
    const user = await this.userService.findBy({
      id: guestId,
      role: Role.ARTISAN,
      deletedAt: null,
    });

    if (!user) {
      throw new BadRequestException('Artisan not found');
    }

    const wishlist = await this.prisma.wishlist.findFirst({
      where: { AND: [{ ownerId }, { guestId }, { deletedAt: null }] },
    });

    if (wishlist) {
      throw new BadRequestException(
        'Cet artisan a déjà été ajouté aux favoris',
      );
    }

    const wishlistCreate = await this.prisma.wishlist.create({
      data: {
        ownerId,
        guestId,
      },
    });

    return wishlistCreate;
  }

  async removeFromWishlist(guestId: string, ownerId: string) {
    const user = await this.userService.findBy({
      id: guestId,
      role: Role.ARTISAN,
      deletedAt: null,
    });

    if (!user) {
      throw new BadRequestException('User not found');
    }

    const wishlist = await this.prisma.wishlist.findFirst({
      where: { AND: [{ ownerId }, { guestId }] },
    });

    if (!wishlist) {
      throw new BadRequestException(
        "Cet artisan n'a pas encore été ajouté aux favoris",
      );
    }

    if (wishlist.deletedAt) {
      throw new BadRequestException(
        'Cet artisan est déjà supprimé de la liste des favoris',
      );
    }
    return await this.prisma.wishlist.update({
      where: { id: wishlist.id },
      data: {
        deletedAt: new Date(),
      },
    });
  }
}
