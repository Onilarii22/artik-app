import { customAlphabet } from 'nanoid';

export function generateOtp() {
  const len = 5;
  const otp = customAlphabet('1234567890')(len);
  return otp;
}

export function generateToken() {
  const len = 64;
  const token = customAlphabet('azertyuiopqsdfghjklmwxcvbn1234567890')(len);
  return token;
}

export function generateReference(name: string) {
  const firstPart = name.toUpperCase().slice(0, 3);
  const number = '1234567890';

  const reference = [
    firstPart,
    customAlphabet(number)(3),
    customAlphabet(number)(3),
  ].join('-');
  console.log({ reference });

  return reference;
}
