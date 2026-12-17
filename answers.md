# Lab L4 · Answers (67101865)

## ตาราง Story → หน้าจอ → Route

| Story | หน้าจอ (Class) | Route และข้อมูลบนลูกศร |
| :--- | :--- | :--- |
| S1: See my task list | `HomeScreen` | หน้าแรกของแอป (hub) แสดงรายการ task ทั้งหมด |
| S2: Add a task | `AddScreen` | `Home → Add`: `push AddScreen()` (ไม่ส่งค่าเข้า) / `Add → Home`: `pop(Task(title))` |
| S3: Open a task, mark it done | `DetailScreen` | `Home → Detail`: `push DetailScreen(task: t)` / `Detail → Home`: `pop(true)` |
| S4: Going back never loses my list | `HomeScreen` (หลังกด back) | กดปุ่มย้อนกลับ = `pop(null)` รายการเดิมยังอยู่ครบและแอปไม่ crash |

---

## ตารางทดสอบ 5 กรณี

| กรณี | การกระทำ | ผลที่คาดหวัง | ผลจริง |
| :--- | :--- | :--- | :--- |
| ปกติ | `+` → พิมพ์ `"buy cake"` → Enter | แถวใหม่ `"buy cake"` สถานะ `Open` | ขึ้นแถว `"buy cake"` สถานะ `Open` บนหน้า Home (ทดสอบจริงบน SM S928B) |
| ขอบเขต | `+` → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | [ใส่ผลจริงหลังทดสอบบนมือถือหรือรัน flutter test] |
| ล้มเหลว | `+` → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | [ใส่ผลจริงหลังทดสอบบนมือถือหรือรัน flutter test] |
| ปกติ | แตะแถว `"Read T4 notes"` → กด `Mark done` | แถวนั้นแสดง `Done` | แถว `"Read T4 notes"` เปลี่ยนเป็น `Done` บนหน้า Home (ทดสอบจริงบน SM S928B) |
| Lifecycle | เปิดแถว → กดปุ่ม Home → เปิดแอปอีกครั้ง → กด back | `initState` → `paused` → `dispose` | ได้ลำดับ `Detail: initState` → `App: paused` → `Detail: dispose` บน SM S928B |

ผลรวม `flutter test`: [วางผลสรุปจาก flutter test เช่น +7: All tests passed!]

---

## Log Lifecycle จริง (จาก Terminal บน SM S928B)

```text
I/flutter (29324): Detail: initState
I/flutter (29324): App: paused
I/flutter (29324): Detail: dispose
```

---

## Q1 · Story สู่โค้ด
* **แต่ละหน้าจอและลูกศรตอบ story ข้อไหน:**
  * หน้า `HomeScreen` เป็นจุดเริ่มต้นสำหรับดูรายการงานทั้งหมด ตอบ **S1** และทำหน้าที่เก็บ state รายการไม่ให้หายเมื่อย้อนกลับ ตอบ **S4**
  * เส้นทาง `Home ↔ Add` ตอบ **S2** (เปิดหน้า `AddScreen` เพื่อพิมพ์งานใหม่และส่ง `Task` กลับมาเพิ่มในลิสต์) โดยกรณีกดลูกศรย้อนกลับจะคืน `null` เพื่อตอบ **S4**
  * เส้นทาง `Home ↔ Detail` ตอบ **S3** (ส่ง `Task` ที่แตะเข้าไปแสดง และรับค่า `true` กลับเมื่อกด `Mark done`)
* **ตัวอย่างลูกศรหนึ่งเส้นในโค้ด (เส้น S3: `Home ↔ Detail`):**
  * ฝั่งเปิดหน้าอยู่ใน `lib/screens/home_screen.dart` ภายในเมธอด `_openDetail` (บรรทัดที่ 25–29): เรียก `await Navigator.push<bool>(context, MaterialPageRoute<bool>(builder: (_) => DetailScreen(task: t)))`
  * ฝั่งส่งกลับอยู่ใน `lib/screens/detail_screen.dart` ในเมธอด `_done()` (บรรทัดที่ 31): เรียก `Navigator.pop(context, true)` จากนั้น `HomeScreen` ตรวจ `if (!mounted || done != true) return;` แล้วเรียก `setState(() => t.done = true);` (บรรทัดที่ 30–31)

## Q2 · การไหลของข้อมูล
* **ทำไมส่ง `Task` ทาง constructor และให้ `Home` ใช้ `await` รับผล:** เพราะการส่งข้อมูลเข้าทาง constructor ทำให้ `DetailScreen` ทำงานอิสระ แค่รับข้อมูลมาแสดงโดยไม่ต้องรู้ว่าหน้า `Home` จัดเก็บลิสต์อย่างไร ส่วนการให้ `HomeScreen` ถือลิสต์ `_tasks` ไว้จุดเดียวและรอรับผลจาก `await Navigator.push(...)` ช่วยให้การแก้ไข state รวมอยู่ที่เดียว UI จึงอัปเดตถูกต้องทุกครั้งและลดบั๊กจากการแก้ข้อมูลข้ามหน้าจอ
* **ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดรับมืออย่างไร:** `Navigator.push` จะได้ค่า `null` กลับมา ใน `lib/screens/home_screen.dart` จึงรองรับค่า nullable (`Task?` และ `bool?`) และดักไว้ก่อน `setState` ด้วย `if (!mounted || task == null) return;` ใน `_openAdd()` และ `if (!mounted || done != true) return;` ใน `_openDetail()` เพื่อไม่ให้แอป crash และคงรายการเดิมไว้

## Q3 · Lifecycle
* **ลำดับ log ที่ได้และเหตุผล:** log แสดงลำดับ `Detail: initState` → `App: paused` → `Detail: dispose` เพราะ `initState()` จะถูกเรียกครั้งแรกที่สร้างหน้า `DetailScreen` จากนั้นเมื่อกดปุ่ม Home พับแอปลงไปเบื้องหลัง `AppLifecycleListener` จะจับ event `onPause` ได้ และเมื่อกลับมาแล้วกด Back หน้า `DetailScreen` ถูกนำออกจาก stack จึงเรียก `dispose()` เพื่อปล่อยทรัพยากรและยกเลิก listener
* **แอปจริงควรบันทึกอะไรใน `onPause`:** ควรเซฟข้อมูลสำคัญที่ผู้ใช้เพิ่งแก้แต่ยังไม่ได้กดบันทึก (เช่น ฉบับร่างข้อความ ข้อมูลฟอร์ม หรือรายการ task ที่เปลี่ยนแปลง) ลงพื้นที่จัดเก็บถาวร และพักการทำงานที่เปลืองแบตเตอรี่ เช่น ตัวจับเวลาหรือเสียง เพื่อไม่ให้ข้อมูลหายหากระบบปิดแอปขณะอยู่เบื้องหลัง

## การใช้ AI
ใช้ AI ช่วยตรวจทานโค้ดของแอป ช่วยเรียบเรียงโครงสร้างคำตอบในไฟล์นี้ และช่วยสร้างร่างแผนผัง navigation (`67101865_L4_S4.png`) โดยได้นำโค้ดมารันจริงบน SM S928B เก็บภาพหน้าจอ S1–S3 บันทึก log lifecycle และตรวจสอบผลเทสต์ด้วยตนเอง