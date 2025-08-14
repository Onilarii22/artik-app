import {
  Controller,
  Get,
  Body,
  Patch,
  Param,
  Query,
  Session,
} from '@nestjs/common';
import { SessionService } from './session.service';
import { PaginationDto } from '../../helpers/pagination.dto';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { Role } from '@prisma/client';
import { SessionSanitized } from '../../helpers/type';
import { LogoutDto } from './session.dto';
import { AllowRoles } from '../../decorators/allow-roles.decorator';
import { LogInfo } from '../../decorators/log.decorator';
import { allRoles } from '../../middleware/auth.middleware';

@ApiBearerAuth()
@ApiTags('Sessions')
@Controller('sessions')
@AllowRoles([Role.SUPERADMIN])
export class SessionController {
  constructor(private readonly sessionService: SessionService) {}

  @Patch('logout')
  @LogInfo('Déconnection utilisateur')
  async logout(@Body() data: LogoutDto) {
    return await this.sessionService.logout(data.accessToken);
  }

  @Get('me')
  @LogInfo('Recherche utilisateur connecté')
  @AllowRoles(allRoles)
  async me(@Session() session: SessionSanitized) {
    return await this.sessionService.me(session.accessToken);
  }

  @Get()
  @LogInfo('Liste sessions')
  @AllowRoles([Role.SUPERADMIN])
  async all(@Query() args: PaginationDto) {
    return await this.sessionService.findAll(args);
  }

  @Get(':userId')
  @LogInfo("Recherche d'un utilisateur")
  @AllowRoles([Role.SUPERADMIN])
  async userSessions(@Param('userId') userId: string) {
    return await this.sessionService.findByUserId(userId);
  }
}
