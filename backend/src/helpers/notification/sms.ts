import axios from 'axios';
import { readFile } from 'fs/promises';
import { join } from 'path';
import { cwd } from 'process';
import { Env } from '../env';
import { twig } from 'twig';

// export type SmsPayload<T> = {
//   contacts: object[];
//   template: string;
//   data: T;
// };

// export async function sendSms<T>(data: SmsPayload<T>) {
//   const url = Env.smsSenderUrl;
//   const templatePath = join(cwd(), `dist/templates/sms/${data.template}.html`);
//   const body = await readFile(templatePath, 'utf-8');
//   const compiled = twig({ data: body }).render(data.data) ?? '';

//   const payload = {
//     contacts: data.contacts,
//     body: compiled,
//     sender: 'SIPI-GDIZ',
//   };
//   try {
//     const response = await axios.post(url, payload, {
//       headers: { api_key: Env.apiKeyBomboo },
//     });
//     console.log({ response });
//   } catch (error) {
//     console.log(`Sms not sent: ${error.message}`, data);
//     return { status: error.status, message: error.message };
//   }
// }
