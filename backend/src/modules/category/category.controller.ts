import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  Query,
} from '@nestjs/common';
import { CategoryService } from './category.service';
import { CreateCategoryDto } from './dto/create-category.dto';
import { UpdateCategoryDto } from './dto/update-category.dto';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { PaginationDto } from '../../helpers/pagination.dto';
import { LogInfo } from '../../decorators/log.decorator';
import { Role } from '@prisma/client';
import { AllowRoles } from '../../decorators/allow-roles.decorator';

@Controller('categories')
@ApiTags('Categories')
@ApiBearerAuth()
export class CategoryController {
  constructor(private readonly categoryService: CategoryService) {}

  @Post()
  @LogInfo('Création catégorie')
  @AllowRoles([Role.SUPERADMIN])
  async create(@Body() createCategoryDto: CreateCategoryDto) {
    return await this.categoryService.create(createCategoryDto);
  }

  @Get()
  @LogInfo('Liste catégorie')
  async findAll(@Query() args: PaginationDto) {
    return await this.categoryService.findAll(args);
  }

  @Get(':id')
  @AllowRoles([Role.ARTISAN, Role.SUPERADMIN, Role.CLIENT])
  @LogInfo("Recherche d'une catégorie")
  async findById(@Param('id') id: string) {
    return await this.categoryService.findById(id);
  }

  @Patch(':id')
  @LogInfo('Modification catégorie')
  @AllowRoles([Role.SUPERADMIN])
  async update(
    @Param('id') id: string,
    @Body() updateCategoryDto: UpdateCategoryDto,
  ) {
    return await this.categoryService.update(id, updateCategoryDto);
  }

  @Delete(':id')
  @AllowRoles([Role.ARTISAN, Role.SUPERADMIN])
  @LogInfo('Suppression catégorie')
  @AllowRoles([Role.SUPERADMIN])
  async remove(@Param('id') id: string) {
    return await this.categoryService.remove(id);
  }
}
