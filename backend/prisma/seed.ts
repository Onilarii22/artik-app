import {
  PrismaClient,
  Role,
  UserStatus,
  OrderStatus,
  PaymentStatus,
  PaymentType,
  MessageType,
} from '@prisma/client';
import { hash } from 'bcrypt';

const prisma = new PrismaClient();

async function main() {
  // Super aministrateur
  const superadmin = await prisma.user.create({
    data: {
      firstname: 'Super',
      lastname: 'Admin',
      email: 'admin@artik.com',
      phone: '2290197921788',
      password: await hash('Test@123', 10),
      role: Role.SUPERADMIN,
      status: UserStatus.ACTIVE,
    },
  });

  // await prisma.user.update({
  //   where: { email: 'admin@artik.com' },
  //   data: {
  //     email: 'admin@yopmail.com',
  //   },
  // });

  // Catégories
  const coiffure = await prisma.category.create({
    data: {
      name: 'Coiffure',
    },
  });

  const couture = await prisma.category.create({
    data: {
      name: 'Couture',
    },
  });

  const maquillage = await prisma.category.create({
    data: {
      name: 'Maquillage',
    },
  });

  // Artisans
  const artisan1 = await prisma.user.create({
    data: {
      firstname: 'Fatou',
      lastname: 'Sow',
      email: 'fatou@yopmail.com',
      phone: '2290191234567',
      password: await hash('Test@123', 10),
      role: Role.ARTISAN,
      status: UserStatus.ACTIVE,
      location: 'Cotonou',
      categoryId: coiffure.id,
    },
  });

  const artisan2 = await prisma.user.create({
    data: {
      firstname: 'Nadine',
      lastname: 'Akossiwa',
      email: 'nadine@yopmail.com',
      phone: '2290192345678',
      password: await hash('Test@123', 10),
      role: Role.ARTISAN,
      status: UserStatus.ACTIVE,
      location: 'Abomey-Calavi',
      categoryId: couture.id,
    },
  });

  const artisan3 = await prisma.user.create({
    data: {
      firstname: 'Pauline',
      lastname: 'ADAKA',
      email: 'pauline@yopmail.com',
      phone: '2290192345671',
      password: await hash('Test@123', 10),
      role: Role.ARTISAN,
      status: UserStatus.ACTIVE,
      location: 'Abomey-Calavi',
      categoryId: maquillage.id,
    },
  });

  // Clients
  const client1 = await prisma.user.create({
    data: {
      firstname: 'Marc',
      lastname: 'Agboka',
      email: 'marc@yopmail.com',
      phone: '2290190112233',
      password: await hash('Test@123', 10),
      role: Role.CLIENT,
      status: UserStatus.ACTIVE,
    },
  });

  const client2 = await prisma.user.create({
    data: {
      firstname: 'Missie',
      lastname: 'ZANOU',
      email: 'missie@yopmail.com',
      phone: '2290190112234',
      password: await hash('Test@123', 10),
      role: Role.CLIENT,
      status: UserStatus.ACTIVE,
    },
  });

  // Services
  const service1 = await prisma.service.create({
    data: {
      name: 'Tresses africaines',
      price: 5000,
      categoryId: coiffure.id,
      artisanId: artisan1.id,
    },
  });

  const service2 = await prisma.service.create({
    data: {
      name: 'Robe sur mesure',
      price: 15000,
      categoryId: couture.id,
      artisanId: artisan2.id,
    },
  });

  const service3 = await prisma.service.create({
    data: {
      name: 'Makup mariage',
      price: 25000,
      categoryId: couture.id,
      artisanId: artisan3.id,
    },
  });

  const tresses = await prisma.service.create({
    data: {
      name: 'Tresses africaines',
      price: 10000,
      categoryId: coiffure.id,
      artisanId: artisan3.id,
    },
  });

  // Scedules
  await prisma.schedule.createMany({
    data: [
      {
        id: 'schedule1',
        clientId: client1.id,
        artisanId: artisan1.id,
        serviceId: service1.id,
        createdAt: new Date('2025-08-05T10:00:00Z'),
      },
      {
        id: 'schedule2',
        clientId: client2.id,
        artisanId: artisan1.id,
        serviceId: service1.id,
        createdAt: new Date('2025-08-06T14:00:00Z'),
      },
      {
        id: 'schedule3',
        clientId: client1.id,
        artisanId: artisan2.id,
        serviceId: service2.id,
        createdAt: new Date('2025-08-07T09:00:00Z'),
      },
      {
        id: 'schedule4',
        clientId: client1.id,
        artisanId: artisan3.id,
        serviceId: service3.id,
        createdAt: new Date('2025-03-10T18:00:00Z'),
      },
      {
        id: 'schedule5',
        clientId: client1.id,
        artisanId: artisan3.id,
        serviceId: service3.id,
        createdAt: new Date('2025-09-07T16:00:00Z'),
      },
    ],
  });

  // Commande
  const order1 = await prisma.order.create({
    data: {
      status: OrderStatus.WAITING_CONFIRMATION,
      serviceId: service1.id,
      userId: client1.id,
    },
  });

  const order2 = await prisma.order.create({
    data: {
      status: OrderStatus.IN_PROGRESS,
      userId: client2.id,
      serviceId: tresses.id,
    },
  });

  // Paiement
  await prisma.payment.create({
    data: {
      amount: 5000,
      paymentType: PaymentType.CASH,
      paymentStatus: PaymentStatus.PENDING,
      orderId: order1.id,
    },
  });

  await prisma.payment.create({
    data: {
      amount: 10000,
      orderId: order2.id,
      paymentType: PaymentType.ONLINE,
      paymentStatus: PaymentStatus.PENDING,
    },
  });

  // Message
  await prisma.message.create({
    data: {
      text: 'Bonjour, je suis intéressé par votre service !',
      senderId: client1.id,
      receiverId: artisan1.id,
    },
  });

  await prisma.message.create({
    data: {
      text: 'Bonjour, j’aimerais savoir si vous êtes disponible ce samedi.',
      senderId: client2.id,
      receiverId: artisan3.id,
      type: MessageType.TEXT,
    },
  });

  // Review
  await prisma.review.create({
    data: {
      rating: 5,
      comment: 'Excellent travail, très satisfaite !',
      clientId: client1.id,
      serviceId: service1.id,
    },
  });
}

main()
  .then(() => {
    console.log('Seeding terminé !');
    prisma.$disconnect();
  })
  .catch((e) => {
    console.error('❌ Erreur lors du seed :', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });

//   import {
//   PrismaClient,
//   Role,
//   UserStatus,
//   OrderStatus,
//   PaymentStatus,
//   PaymentType,
//   MessageType,
// } from '@prisma/client';
// import { hash } from 'bcrypt';

// const prisma = new PrismaClient();

// async function main() {
//   // Super administrateur
//   const superadmin = await prisma.user.upsert({
//     where: { email: 'admin@artik.com' },
//     update: {},
//     create: {
//       firstname: 'Super',
//       lastname: 'Admin',
//       email: 'admin@artik.com',
//       phone: '2290197921788',
//       password: await hash('Test@123', 10),
//       role: Role.SUPERADMIN,
//       status: UserStatus.ACTIVE,
//     },
//   });

//   // Catégories
//   const coiffure = await prisma.category.upsert({
//     where: { name: 'Coiffure' },
//     update: {},
//     create: { name: 'Coiffure' },
//   });

//   const couture = await prisma.category.upsert({
//     where: { name: 'Couture' },
//     update: {},
//     create: { name: 'Couture' },
//   });

//   const maquillage = await prisma.category.upsert({
//     where: { name: 'Maquillage' },
//     update: {},
//     create: { name: 'Maquillage' },
//   });

//   // Artisans
//   const artisan1 = await prisma.user.upsert({
//     where: { email: 'fatou@yopmail.com' },
//     update: {},
//     create: {
//       firstname: 'Fatou',
//       lastname: 'Sow',
//       email: 'fatou@yopmail.com',
//       phone: '2290191234567',
//       password: await hash('Test@123', 10),
//       role: Role.ARTISAN,
//       status: UserStatus.ACTIVE,
//       location: 'Cotonou',
//       categoryId: coiffure.id,
//     },
//   });

//   const artisan2 = await prisma.user.upsert({
//     where: { email: 'nadine@yopmail.com' },
//     update: {},
//     create: {
//       firstname: 'Nadine',
//       lastname: 'Akossiwa',
//       email: 'nadine@yopmail.com',
//       phone: '2290192345678',
//       password: await hash('Test@123', 10),
//       role: Role.ARTISAN,
//       status: UserStatus.ACTIVE,
//       location: 'Abomey-Calavi',
//       categoryId: couture.id,
//     },
//   });

//   const artisan3 = await prisma.user.upsert({
//     where: { email: 'pauline@yopmail.com' },
//     update: {},
//     create: {
//       firstname: 'Pauline',
//       lastname: 'ADAKA',
//       email: 'pauline@yopmail.com',
//       phone: '2290192345671',
//       password: await hash('Test@123', 10),
//       role: Role.ARTISAN,
//       status: UserStatus.ACTIVE,
//       location: 'Abomey-Calavi',
//       categoryId: maquillage.id,
//     },
//   });

//   // Clients
//   const client1 = await prisma.user.upsert({
//     where: { email: 'marc@yopmail.com' },
//     update: {},
//     create: {
//       firstname: 'Marc',
//       lastname: 'Agboka',
//       email: 'marc@yopmail.com',
//       phone: '2290190112233',
//       password: await hash('Test@123', 10),
//       role: Role.CLIENT,
//       status: UserStatus.ACTIVE,
//     },
//   });

//   const client2 = await prisma.user.upsert({
//     where: { email: 'missie@yopmail.com' },
//     update: {},
//     create: {
//       firstname: 'Missie',
//       lastname: 'ZANOU',
//       email: 'missie@yopmail.com',
//       phone: '2290190112234',
//       password: await hash('Test@123', 10),
//       role: Role.CLIENT,
//       status: UserStatus.ACTIVE,
//     },
//   });

//   // Services
//   const service1 = await prisma.service.upsert({
//     where: { name: 'Tresses africaines' },
//     update: {},
//     create: {
//       name: 'Tresses africaines',
//       price: 5000,
//       categoryId: coiffure.id,
//       artisanId: artisan1.id,
//     },
//   });

//   const service2 = await prisma.service.upsert({
//     where: { name: 'Robe sur mesure' },
//     update: {},
//     create: {
//       name: 'Robe sur mesure',
//       price: 15000,
//       categoryId: couture.id,
//       artisanId: artisan2.id,
//     },
//   });

//   const service3 = await prisma.service.upsert({
//     where: { name: 'Makup mariage' },
//     update: {},
//     create: {
//       name: 'Makup mariage',
//       price: 25000,
//       categoryId: couture.id,
//       artisanId: artisan3.id,
//     },
//   });

//   const tresses = await prisma.service.upsert({
//     where: { name: 'Tresses africaines artisan3' },
//     update: {},
//     create: {
//       name: 'Tresses africaines artisan3',
//       price: 10000,
//       categoryId: coiffure.id,
//       artisanId: artisan3.id,
//     },
//   });

//   // Schedules (ici on garde createMany pour rapidité, mais si besoin tu peux aussi passer en upsert individuel)
//   await Promise.all([
//     prisma.schedule.upsert({
//       where: { id: 'schedule1' },
//       update: {},
//       create: {
//         id: 'schedule1',
//         clientId: client1.id,
//         artisanId: artisan1.id,
//         serviceId: service1.id,
//         createdAt: new Date('2025-08-05T10:00:00Z'),
//       },
//     }),
//     prisma.schedule.upsert({
//       where: { id: 'schedule2' },
//       update: {},
//       create: {
//         id: 'schedule2',
//         clientId: client2.id,
//         artisanId: artisan1.id,
//         serviceId: service1.id,
//         createdAt: new Date('2025-08-06T14:00:00Z'),
//       },
//     }),
//     prisma.schedule.upsert({
//       where: { id: 'schedule3' },
//       update: {},
//       create: {
//         id: 'schedule3',
//         clientId: client1.id,
//         artisanId: artisan2.id,
//         serviceId: service2.id,
//         createdAt: new Date('2025-08-07T09:00:00Z'),
//       },
//     }),
//     prisma.schedule.upsert({
//       where: { id: 'schedule4' },
//       update: {},
//       create: {
//         id: 'schedule4',
//         clientId: client1.id,
//         artisanId: artisan3.id,
//         serviceId: service3.id,
//         createdAt: new Date('2025-03-10T18:00:00Z'),
//       },
//     }),
//     prisma.schedule.upsert({
//       where: { id: 'schedule5' },
//       update: {},
//       create: {
//         id: 'schedule5',
//         clientId: client1.id,
//         artisanId: artisan3.id,
//         serviceId: service3.id,
//         createdAt: new Date('2025-09-07T16:00:00Z'),
//       },
//     }),
//   ]);

//   // Commandes
//   const order1 = await prisma.order.upsert({
//     where: { id: 'order1' },
//     update: {},
//     create: {
//       id: 'order1',
//       status: OrderStatus.WAITING_CONFIRMATION,
//       serviceId: service1.id,
//       userId: client1.id,
//     },
//   });

//   const order2 = await prisma.order.upsert({
//     where: { id: 'order2' },
//     update: {},
//     create: {
//       id: 'order2',
//       status: OrderStatus.IN_PROGRESS,
//       userId: client2.id,
//       serviceId: tresses.id,
//     },
//   });

//   // Paiements
//   await prisma.payment.upsert({
//     where: { id: 'payment1' },
//     update: {},
//     create: {
//       id: 'payment1',
//       amount: 5000,
//       paymentType: PaymentType.CASH,
//       paymentStatus: PaymentStatus.PENDING,
//       orderId: order1.id,
//     },
//   });

//   await prisma.payment.upsert({
//     where: { id: 'payment2' },
//     update: {},
//     create: {
//       id: 'payment2',
//       amount: 10000,
//       orderId: order2.id,
//       paymentType: PaymentType.ONLINE,
//       paymentStatus: PaymentStatus.PENDING,
//     },
//   });

//   // Messages
//   await prisma.message.upsert({
//     where: { id: 'message1' },
//     update: {},
//     create: {
//       id: 'message1',
//       text: 'Bonjour, je suis intéressé par votre service !',
//       senderId: client1.id,
//       receiverId: artisan1.id,
//     },
//   });

//   await prisma.message.upsert({
//     where: { id: 'message2' },
//     update: {},
//     create: {
//       id: 'message2',
//       text: 'Bonjour, j’aimerais savoir si vous êtes disponible ce samedi.',
//       senderId: client2.id,
//       receiverId: artisan3.id,
//       type: MessageType.TEXT,
//     },
//   });

//   // Reviews
//   await prisma.review.upsert({
//     where: { id: 'review1' },
//     update: {},
//     create: {
//       id: 'review1',
//       rating: 5,
//       comment: 'Excellent travail, très satisfaite !',
//       clientId: client1.id,
//       serviceId: service1.id,
//     },
//   });
// }

// main()
//   .then(() => {
//     console.log('Seeding terminé !');
//   })
//   .catch((e) => {
//     console.error('❌ Erreur lors du seed :', e);
//     process.exit(1);
//   })
//   .finally(async () => {
//     await prisma.$disconnect();
//   });
