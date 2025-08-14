import { config } from 'dotenv';
import { env } from 'process';

config();

export type EnvConfig = {
  port: number;
  kkiapay: {
    apiKey: string;
    private_key: string;
    secret_key: string;
    mode: string;
    coreKkiapayUrl: string;
    sandboxKkiapayUrl: string;
    depositUrl: string;
    getStatusUrl: string;
  };
  swagger: {
    user: string;
    pass: string;
  };
  pdfGeneratorUrl: string;
  email: {
    host: string;
    user: string;
    pass: string;
    from: string;
  };
  attempt: number;
};

export const Env: EnvConfig = {
  port: env.PORT ? parseInt(env.PORT) : 3100,
  kkiapay: {
    mode: env.MODE ?? 'SANDBOX',
    coreKkiapayUrl: env.CORE_KKIAPAY_URL ?? '',
    sandboxKkiapayUrl: env.SANDBOX_KKIAPAY_URL ?? '',
    apiKey: env.KKP_API_KEY ?? '',
    private_key: env.KKP_PRIVATE_KEY ?? '',
    secret_key: env.KKP_SECRET_KEY ?? '',
    depositUrl: env.KKP_DEPOSIT_URL ?? '',
    getStatusUrl: env.KKP_GET_STATUS_URL ?? '',
  },
  swagger: { user: env.SWG_USER ?? '', pass: env.SWG_PASS ?? '' },
  pdfGeneratorUrl: env.PDF_GENERATOR_URL ?? '',
  email: {
    host: env.HOST ?? '',
    user: env.MAIL_USER ?? '',
    pass: env.PASS ?? '',
    from: env.FROM ?? '',
  },
  attempt: env.ATTEMPT ? parseInt(env.ATTEMPT) : 5,
};
