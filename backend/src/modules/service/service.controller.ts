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
import { ServiceService } from './service.service';
import { CreateServiceDto } from './dto/create-service.dto';
import { UpdateServiceDto } from './dto/update-service.dto';
import { PaginationDto } from '../../helpers/pagination.dto';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { LogInfo } from '../../decorators/log.decorator';
import { AllowRoles } from '../../decorators/allow-roles.decorator';
import { Role } from '@prisma/client';
import { SessionSanitized } from 'src/helpers/type';

@Controller('services')
@ApiTags('Services')
@ApiBearerAuth()
@AllowRoles([Role.ARTISAN, Role.SUPERADMIN])
export class ServiceController {
  constructor(private readonly serviceService: ServiceService) {}

  @Post()
  @LogInfo('Création service')
  async create(
    @Body() createServiceDto: CreateServiceDto,
    @Session() session: SessionSanitized,
  ) {
    return await this.serviceService.create(createServiceDto, session.userId);
  }

  @Get()
  @LogInfo('Liste service')
  async findAll(@Query() args: PaginationDto) {
    return await this.serviceService.findAll(args);
  }

  @Get('artisan')
  @LogInfo("Liste des services de l'artisan connecté")
  async findByArtisanId(
    @Session() session: SessionSanitized,
    @Query() args: PaginationDto,
  ) {
    return await this.serviceService.findAllServicesByArtisan(
      session.userId,
      args,
    );
  }

  @Get(':id')
  @LogInfo("Recherche d'un service")
  async findById(@Param('id') id: string) {
    return await this.serviceService.findById(id);
  }

  @Get('artisan/:artisanId')
  @AllowRoles([Role.CLIENT])
  @LogInfo("Recherche des services d'un artisan par un client")
  async findBy(@Param('artisanId') artisanId: string) {
    return await this.serviceService.findBy({ artisanId });
  }

  @Patch(':id')
  @LogInfo('Modification service')
  async update(
    @Param('id') id: string,
    @Body() updateServiceDto: UpdateServiceDto,
  ) {
    return await this.serviceService.update(id, updateServiceDto);
  }

  @Delete(':id')
  @LogInfo('Suppression service')
  async remove(@Param('id') id: string) {
    return await this.serviceService.remove(id);
  }
}
