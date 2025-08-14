import * as ExcelJS from 'exceljs';
import { Response } from 'express';

export type ObjectSheetData = {
  [sheetName: string]: Record<string, Record<string, any>>;
};

export async function exportListToExcel(
  data: any[],
  res: Response,
  fileName: string,
) {
  const workbook = new ExcelJS.Workbook();
  const worksheet = workbook.addWorksheet('My List');

  // Assuming data is an array of objects with consistent keys
  if (data.length === 0) {
    worksheet.addRow(['No data available']);
  } else {
    const columns = Object.keys(data[0]).map((key) => ({ header: key, key }));
    worksheet.columns = columns;

    data.forEach((item) => {
      worksheet.addRow(item);
    });
  }

  // Set response headers
  res.setHeader(
    'Content-Type',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  );
  res.setHeader('Content-Disposition', `attachment; filename="${fileName}"`);

  await workbook.xlsx.write(res);
  res.end();
}

export async function exportObjectSheetsToExcel(
  sheets: ObjectSheetData,
  res: Response,
  fileName: string,
) {
  const workbook = new ExcelJS.Workbook();

  Object.entries(sheets).forEach(([sheetName, sheetData]) => {
    const worksheet = workbook.addWorksheet(sheetName || 'Sheet');

    const rows = Object.entries(sheetData).map(([key, value]) => ({
      '   ': key,
      ...value,
    }));

    if (rows.length === 0) {
      worksheet.addRow(['No data available']);
    } else {
      const columns = Object.keys(rows[0]).map((key) => ({ header: key, key }));
      worksheet.columns = columns;
      rows.forEach((row) => worksheet.addRow(row));
    }
  });

  // Set response headers
  res.setHeader(
    'Content-Type',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  );
  res.setHeader('Content-Disposition', `attachment; filename="${fileName}"`);

  await workbook.xlsx.write(res);
  res.end();
}
