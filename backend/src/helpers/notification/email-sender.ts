import { Injectable } from '@nestjs/common';
import { createTransport } from 'nodemailer';
import { join, resolve } from 'path';
import { readFile } from 'fs/promises';
import { Env } from '../env';
import { twig } from 'twig';
import { cwd } from 'process';

export class FileAttachment {
  filename: string;
  path: string;
}

export class CreateEmail {
  to: string;
  subject: string;
  content?: string;
  template?: string;
  data?: any;
  from?: string;
  cc?: string;
  attachments?: FileAttachment[];
  host?: string;
  user?: string;
  pass?: string;
}

export async function sendEmail(data: CreateEmail) {
  const { host, pass } = data;

  const transport = createTransport({
    host: host ?? Env.email.host,
    port: 465,
    secure: true,
    auth: {
      user: Env.email.user,
      pass: pass ?? Env.email.pass,
    },
  });
  console.log({
    host: host ?? Env.email.host,
    port: 465,
    secure: true,
    auth: {
      user: Env.email.user,
      pass: pass ?? Env.email.pass,
    },
  });
  return await transport.sendMail({
    from: data.from ?? Env.email.from,
    to: data.to,
    html:
      data.content ??
      (await parseEmailTemplate(data.template!, data.data ?? {})),
    subject: data.subject ?? '',
    ...(data.cc ? { cc: data.cc } : {}),
    ...(data.attachments ? { attachments: data.attachments } : {}),
  });
}

async function getTemplateFileContent(name: string) {
  const filePath = resolve(cwd(), 'dist/templates/email');
  const fileName = join(filePath, `${name}.html`);
  const content = await readFile(fileName, 'utf-8');
  return twig({ data: content });
}

export async function parseEmailTemplate(templateName: string, data: any) {
  return (await getTemplateFileContent(templateName)).render(data);
}
