# Lao Web Studio V3.2 — PWA Application

พัฒนาต่อจาก V3.1 โดยคงการทำงานเดิมทั้งหมด และเพิ่มความสามารถติดตั้งเป็นแอปบน iPhone, Android และคอมพิวเตอร์

## เพิ่มใหม่
- Web App Manifest
- Service Worker
- Offline fallback page
- App icons 180/192/512 px และ maskable icon
- ปุ่ม Install App บนอุปกรณ์ที่รองรับ
- Shortcut ไปหน้า Admin และ Appointments
- รองรับ GitHub Pages แบบ repository subpath

## การติดตั้งบน iPhone
เปิดเว็บไซต์ใน Safari → Share → Add to Home Screen → Add

## Android / Chrome
เปิดเว็บไซต์ → กด Install App หรือเมนู Install app

## Supabase
ไม่ต้องรัน SQL ใหม่ ใช้ Supabase และข้อมูลเดิมของ V3.1 ได้ทันที

## หมายเหตุ
ครั้งแรกต้องเปิดเว็บไซต์ผ่านอินเทอร์เน็ตเพื่อให้ Service Worker บันทึกไฟล์หลัก หลังจากนั้นหน้าเว็บพื้นฐานเปิดได้แบบ Offline แต่ข้อมูลสดจาก Supabase ยังต้องใช้อินเทอร์เน็ต
