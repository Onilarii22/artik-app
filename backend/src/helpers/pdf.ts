import { join } from 'path';
import { Env } from './env';
import { cwd } from 'process';
import { mkdir, readFile } from 'fs/promises';
import axios from 'axios';
import {
  BadRequestException,
  InternalServerErrorException,
} from '@nestjs/common';
import { createWriteStream } from 'fs';
import { nanoid } from 'nanoid';
import { PrismaClient } from '@prisma/client';

export type PDF<T> = {
  template: string;
  data: T;
};

export async function generatePdf<T>(data: PDF<T>) {
  const url = Env.pdfGeneratorUrl;
  const templatePath = join(cwd(), `dist/templates/pdf/${data.template}.html`);
  const document = await readFile(templatePath, 'utf-8');

  const payload = {
    projectId: 'enotaire',
    document,
    data: data.data,
  };

  try {
    const response = await axios.post(url, payload);

    console.log({ response });
    return {
      url: `https://pdfgenerator.opensi.co/pdf/i/${response.data.fileName}`,
    };
  } catch (error) {
    throw new InternalServerErrorException('Echec de la génération du PDF');
  }
}

export async function downloadAndSavePdf<T>(
  data: PDF<T>,
  prisma: PrismaClient,
): Promise<string> {
  const { url } = await generatePdf(data);

  const uploadsDir = join(cwd(), '/uploads');

  const originalName = url.split('/').pop();
  if (!originalName) {
    throw new BadRequestException('Invalid PDF URL');
  }

  console.log({ uploadsDir });

  await mkdir(uploadsDir, { recursive: true });

  const date = new Date().toISOString().replace(/[:., ]/g, '-');
  const fileNam = `${nanoid(12)}_${date}_${originalName}`;
  const fileName = fileNam.replace(/[:., ]/g, '-');

  const filePath = join(uploadsDir, fileName.replace(/[:., ]/g, '_'));
  const response = await axios.get(url, { responseType: 'stream' });

  const writer = createWriteStream(filePath);

  await new Promise((resolve, reject) => {
    response.data.pipe(writer);
    writer.on('finish', () => {
      resolve(filePath);
    });
    writer.on('error', reject);
  });

  const fileCreated = await prisma.file.create({
    data: {
      originalName: originalName,
      path: filePath,
      mimetype: 'pdf',
    },
  });

  return fileCreated.id;
}
