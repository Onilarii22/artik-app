import { Env } from './env';

export function getSafeMsisdn(phone: string) {
  if (!phone.startsWith('229')) {
    if (!phone.startsWith('01')) {
      return `01${phone}`;
    }

    return `${phone}`;
  }
  // const prefixe = phone.slice(0, 3);
  const rest = phone.slice(3);

  if (rest.startsWith('01')) {
    return phone;
  }
  return `$01${rest}`;
}

// export function getMsisdnProvider(msisdn: string) {
//   const phone = getSafeMsisdn(msisdn);

//   const prefixe = phone.slice(0, 3);

//   if (Env.prefixes.mtn.includes(prefixe)) return 'MTN';
//   if (Env.prefixes.moov.includes(prefixe)) return 'MOOV';
//   if (Env.prefixes.celtis.includes(prefixe)) return 'CELTIIS';

//   return 'MOOV';
// }
