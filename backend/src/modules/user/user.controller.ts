import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  Query,
  Session,
} from '@nestjs/common';
import { UserService } from './user.service';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { LogInfo } from '../../decorators/log.decorator';
import { PaginationWithStatusDto } from '../../helpers/pagination.dto';
import { AllowRoles } from '../../decorators/allow-roles.decorator';
import { SessionSanitized } from '../../helpers/type';
import { allRoles } from '../../middleware/auth.middleware';
import { UpdateUserDto } from './dto/create-user.dto';

@Controller('users')
@ApiTags('Users')
@ApiBearerAuth()
export class UserController {
  constructor(private readonly userService: UserService) {}

  @Get()
  @LogInfo('Liste utilisateur')
  @AllowRoles(allRoles)
  async findAll(@Query() args: PaginationWithStatusDto) {
    return await this.userService.findAll(args);
  }

  @Get(':id')
  @LogInfo("Recherche d'un utilisateur")
  async findById(@Param('id') id: string) {
    return await this.userService.findById(id);
  }

  @Patch(':id')
  @LogInfo('Modification utilisateur')
  async update(
    @Session() session: SessionSanitized,
    @Body() updateUserDto: UpdateUserDto,
  ) {
    return await this.userService.update(session.userId, updateUserDto);
  }

  // @Delete(':id')
  // @LogInfo('Supression utilisateur')
  // async removeSp(@Session() session: SessionSanitized) {
  //   return await this.userService.softDelete(session.userId);
  // }

  @Patch(':id')
  @LogInfo('Modification utilisateur')
  @AllowRoles(['SUPERADMIN'])
  async updateSp(
    @Param('id') id: string,
    @Body() updateUserDto: UpdateUserDto,
  ) {
    return await this.userService.update(id, updateUserDto);
  }

  @Delete(':id')
  @LogInfo('Supression utilisateur admin')
  @AllowRoles(['SUPERADMIN'])
  async remove(@Param('id') id: string) {
    return await this.userService.softDelete(id);
  }
}
