import { Controller, Get, Param, Post, Session } from '@nestjs/common';
import { WishlistService } from './wishlist.service';
import { AllowRoles } from 'src/decorators/allow-roles.decorator';
import { LogInfo } from 'src/decorators/log.decorator';
import { SessionSanitized } from 'src/helpers/type';
import { Role } from '@prisma/client';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';

@Controller('wishlist')
@ApiTags('Wishlists')
@ApiBearerAuth()
export class WishlistController {
  constructor(private readonly wishlistService: WishlistService) {}

  @Get()
  @LogInfo('Liste des favoris')
  async wishList(@Session() session: SessionSanitized) {
    return await this.wishlistService.wishlist(session.userId);
  }

  @Get(':id')
  @LogInfo('Liste des favoris par un administrateur')
  @AllowRoles([Role.SUPERADMIN])
  async wishListSp(@Param('id') id: string) {
    return await this.wishlistService.wishlist(id);
  }

  @Post('add-artisan/:artisanId')
  @LogInfo("Ajout d'artisan dans la liste des favoris")
  @AllowRoles([Role.SUPERADMIN, Role.CLIENT])
  async add(
    @Param('artisanId') artisanId: string,
    @Session() session: SessionSanitized,
  ) {
    return await this.wishlistService.addToWishlist(artisanId, session.userId);
  }

  @Post('remove-artisan/:artisanId')
  @LogInfo("Suppression d'artisan de la liste des favoris")
  @AllowRoles([Role.SUPERADMIN, Role.CLIENT])
  async remove(
    @Param('artisanId') artisanId: string,
    @Session() session: SessionSanitized,
  ) {
    return await this.wishlistService.removeFromWishlist(
      artisanId,
      session.userId,
    );
  }
}
