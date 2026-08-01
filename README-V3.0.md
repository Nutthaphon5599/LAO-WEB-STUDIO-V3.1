# Lao Web Studio V3.0 — Unified Admin Language

ฐานพัฒนาจาก V2.9 โดยคงระบบ Supabase, Calendar และ Owner Permissions เดิม

## การแก้ไขหลัก
- หน้า Admin ทุกหน้าใช้ภาษาตามตัวเลือกเดียวกัน: ລາວ / ไทย / English
- เมนู, ปุ่ม, แบบฟอร์ม, ปฏิทิน, Team, Permissions และ Settings เปลี่ยนภาษาพร้อมกัน
- บันทึกภาษาที่เลือกใน localStorage และใช้ต่อในทุกหน้า Admin
- เพิ่มตัวเลือกภาษาในหน้า Settings
- เพิ่มตัวแปลสำหรับเนื้อหาที่ JavaScript สร้างภายหลังด้วย MutationObserver

## Supabase
ไม่ต้องรัน SQL ใหม่สำหรับ V3.0 เพราะเป็นการปรับระบบภาษาเท่านั้น
