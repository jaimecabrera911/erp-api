import {
  Controller,
  Get,
  Post,
  Patch,
  Delete,
  Param,
  Body,
  Query,
} from '@nestjs/common';
import {
  ApiTags,
  ApiOperation,
  ApiBearerAuth,
  ApiQuery,
} from '@nestjs/swagger';
import { ProductCategoriesService } from './product-categories.service';
import { CreateProductCategoryDto } from './dto/create-product-category.dto';
import { UpdateProductCategoryDto } from './dto/update-product-category.dto';
import {
  CurrentUser,
  type AuthenticatedUser,
} from '../auth/decorators/current-user.decorator';
import { Roles } from '../auth/decorators/roles.decorator';

@ApiTags('Product Categories')
@ApiBearerAuth()
@Controller('product-categories')
export class ProductCategoriesController {
  constructor(private service: ProductCategoriesService) {}

  @Get()
  @ApiOperation({ summary: 'List product categories as tree' })
  @ApiQuery({
    name: 'parent_id',
    required: false,
    description: 'Filter by parent category UUID',
  })
  findAll(
    @CurrentUser() user: AuthenticatedUser | undefined,
    @Query('parent_id') parentId?: string,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    if (parentId) return this.service.findAll(cid, parentId);
    return this.service.findTree(cid);
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get product category by ID' })
  findOne(
    @Param('id') id: string,
    @CurrentUser() user: AuthenticatedUser | undefined,
  ) {
    const cid = user?.companyId ?? this.service.getFirstCompanyId();
    return this.service.findOne(id, cid);
  }

  @Post()
  @Roles('admin')
  @ApiOperation({ summary: 'Create a new product category' })
  create(
    @Body() dto: CreateProductCategoryDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.create(dto, user.companyId);
  }

  @Patch(':id')
  @Roles('admin')
  @ApiOperation({ summary: 'Update a product category' })
  update(
    @Param('id') id: string,
    @Body() dto: UpdateProductCategoryDto,
    @CurrentUser() user: AuthenticatedUser,
  ) {
    return this.service.update(id, dto, user.companyId);
  }

  @Delete(':id')
  @Roles('admin')
  @ApiOperation({ summary: 'Delete a product category' })
  remove(@Param('id') id: string, @CurrentUser() user: AuthenticatedUser) {
    return this.service.remove(id, user.companyId);
  }
}
