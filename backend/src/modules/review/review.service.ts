// services/review.service.ts
import {
  ConflictException,
  ForbiddenException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { OrderStatus, Prisma, User } from '@prisma/client';
import { PrismaService } from 'src/prisma/prisma.service';
import { CreateReviewDto } from './review.dto';
import { OrderService } from '../order/order.service';
import { ServiceService } from '../service/service.service';
import { PaginationDto } from 'src/helpers/pagination.dto';
import { paginate } from 'nestjs-prisma-pagination';

@Injectable()
export class ReviewService {
  constructor(
    private prisma: PrismaService,
    private orderService: OrderService,
    private service: ServiceService,
  ) {}

  async createReview(clientId: string, data: CreateReviewDto) {
    const service = await this.service.findBy({
      id: data.serviceId,
    });

    if (!service) {
      throw new Error('Service not found');
    }

    const order = await this.orderService.findBy({
      userId: clientId,
      serviceId: data.serviceId,
      status: OrderStatus.ENDED,
    });

    if (!order) {
      throw new ForbiddenException(
        'You can only review services you have purchased and completed.',
      );
    }

    const existingReview = await this.findBy({
      AND: [{ clientId }, { serviceId: data.serviceId }],
    });

    if (existingReview) {
      throw new ConflictException(
        "There's already an existing review for this service, please update",
      );
    }

    return this.prisma.review.create({
      data: {
        ...data,
        clientId,
        serviceId: data.serviceId,
      },
    });
  }

  async findBy(data: Prisma.ReviewWhereInput) {
    const review = await this.prisma.review.findFirst({
      where: data,
    });
    return review;
  }

  async update(id: string, data: Prisma.ReviewUpdateInput) {
    return this.prisma.review.update({
      where: { id },
      data,
    });
  }

  // Obtenir toutes les reviews d’un artisan (via ses services)

  async findAllReviewsByArtisan(artisanId: string, args?: PaginationDto) {
    const paginationArgs = args ?? { page: 1, limit: 10 };
    const query = paginate(paginationArgs, {
      search: ['name'],
    });

    const where: Prisma.ReviewWhereInput = {
      ...query.where,
      deletedAt: null,
      service: {
        artisanId,
      },
    };
    console.log({ where });

    const count = await this.prisma.review.count({
      where,
    });

    const values = await this.prisma.review.findMany({
      ...query,
      where,
      include: {
        client: { select: { firstname: true, lastname: true } },
        service: { select: { name: true } },
      },
      orderBy: { createdAt: 'desc' },
    });

    return { count, values };
  }

  // Obtenir une review par ID
  async getReviewById(id: string) {
    return this.prisma.review.findUnique({
      where: { id },
      include: {
        client: {
          select: {
            firstname: true,
            lastname: true,
          },
        },
        service: {
          select: {
            name: true,
            artisan: {
              select: {
                firstname: true,
                lastname: true,
              },
            },
          },
        },
      },
    });
  }

  // Supprimer une review (optionnel - seulement si autorisé)
  async deleteReview(reviewId: string, clientId: string) {
    const review = await this.prisma.review.findUnique({
      where: { id: reviewId },
    });

    if (!review) {
      throw new Error('Review not found');
    }

    if (review.clientId !== clientId) {
      throw new Error('You can only delete your own reviews');
    }

    return this.prisma.review.delete({
      where: { id: reviewId },
    });
  }

  // Obtenir la moyenne des notes d’un artisan
  async getAverageRatingByArtisan(artisanId: string): Promise<number> {
    const result = await this.prisma.review.aggregate({
      _avg: {
        rating: true,
      },
      where: {
        service: {
          artisanId,
        },
      },
    });

    return result._avg.rating || 0;
  }
}
