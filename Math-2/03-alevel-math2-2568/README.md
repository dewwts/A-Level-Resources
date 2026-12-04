# Pixelmath LaTeX Template

[ภาษาไทย](#ภาษาไทย) · [English](#english)

---

## ภาษาไทย

เทมเพลตสำหรับทำเอกสารประกอบคอร์ส Pixelmath (ชีท แบบฝึกหัด ข้อสอบเสมือนจริง)
**ไม่ต้องเขียน LaTeX เอง** ให้ Claude Code เขียนให้ทั้งหมด หน้าที่ของเราคือบอกว่าอยากได้อะไร
เตรียมเนื้อหาต้นฉบับ และตรวจ PDF

### เทมเพลตทำอะไรได้บ้าง

- หน้าปก พร้อมคำชี้แจง, สารบัญ, หัวกระดาษ/ท้ายกระดาษ/ลายน้ำ Pixelmath และเลขหน้าอัตโนมัติ
- บท หัวข้อ หัวข้อย่อย, สูตรคณิตศาสตร์, รายการแบบมีเลข/ไม่มีเลข
- กล่องสี สำหรับทฤษฎีบทหรือสูตรสำคัญ (มีหัวกล่องหรือไม่มีก็ได้ เปลี่ยนสีได้ ใส่รูปได้)
- รูปภาพ (มีคำบรรยายหรือไม่มีก็ได้), ตาราง, แผนภาพ/กราฟที่วาดด้วยโค้ด
- ข้อสอบปรนัย 4–5 ตัวเลือก (ตัวเลือกเป็นข้อความ สูตร หรือรูปภาพก็ได้) จัดคอลัมน์ให้อัตโนมัติ
- **ฉบับเฉลย**: วงตัวเลือกที่ถูก แสดงกล่อง "วิธีทำ" และตารางเฉลยคำตอบท้ายชุด;
  **ฉบับนักเรียน**: ซ่อนทั้งหมดนี้

**ดูตัวอย่างผลลัพธ์:** [`build/main.pdf`](build/main.pdf) (ฉบับนักเรียน) และ
[`build/main-solution.pdf`](build/main-solution.pdf) (ฉบับเฉลย)

### เอกสารเก็บไว้ที่ไหน

เอกสารหนึ่งชุดมี 2 โฟลเดอร์ในโฟลเดอร์วิชา (`math/`, `physics/`, `chemistry/`, `drawing/`) เช่น

- `math/01-real-numbers-solution/`: **ฉบับเฉลย** เขียนและแก้ทุกอย่างที่นี่
- `math/01-real-numbers/`: **ฉบับนักเรียน** Claude สร้างจากฉบับเฉลยให้ ห้ามแก้ตรง ๆ

### ติดตั้งครั้งแรก (ทำครั้งเดียว)

1. ติดตั้ง [VS Code](https://code.visualstudio.com/) (พร้อมส่วนขยาย LaTeX Workshop),
   [Git](https://git-scm.com/), [MiKTeX](https://miktex.org/download) (ตอนติดตั้งเลือกให้ติดตั้ง
   package อัตโนมัติ), [Strawberry Perl](https://strawberryperl.com/) และ
   [Claude Code](https://claude.com/claude-code)
2. เปิดโฟลเดอร์หลักของ repo ใน VS Code แล้วเปิด Claude Code **ที่โฟลเดอร์หลักนี้** (ใช้ที่นี่ตลอด ไม่ต้องย้าย)
3. พิมพ์:
   > ช่วยตรวจว่าเครื่องนี้พร้อม build เอกสาร LaTeX ใน template/latex/portrait หรือยัง
   > ถ้าขาดอะไรช่วยติดตั้งหรือบอกวิธี แล้วลอง build ให้ดู
   > จากนั้นตั้งค่า VS Code ของ repo นี้ตาม template/latex/portrait/instructions/structure.md

### เริ่มเอกสารใหม่

1. สั่ง:
   > สร้างเอกสารใหม่ math/01-real-numbers-solution จากเทมเพลต
   > ตั้งชื่อปกว่า "..." และชื่อปกฉบับเฉลยว่า "... (เฉลย)"
2. ใส่ไฟล์ต้นฉบับ (PDF, รูปถ่ายโจทย์, ไฟล์ Word) ไว้ในโฟลเดอร์ `references/` ของเอกสารนั้น
   เช่น `math/01-real-numbers-solution/references/`

### ทำงานกับ Claude

**บอกชื่อโฟลเดอร์เอกสารในข้อความแรกของทุกรอบ** แล้วทำทีละบทหรือทีละหัวข้อ
อ้างอิงไฟล์และเลขหน้าของต้นฉบับให้ชัด ตัวอย่างคำสั่ง:

> ใน math/01-real-numbers-solution ทำบทที่ 1 "ระบบจำนวนจริง" จาก references/ชีทเก่า.pdf หน้า 1–6
> ทฤษฎีบทสำคัญให้ใส่กล่องสี

> เพิ่มแบบฝึกหัดท้ายบทที่ 1 จาก references/โจทย์.pdf ข้อ 1–20 พร้อมเฉลยและวิธีทำ
> ถ้าต้นฉบับไม่มีเฉลยข้อไหน อย่าเดาคำตอบ ให้จดไว้ว่ายังไม่มีเฉลย

> ข้อ 5 ตัวเลือกเป็นรูป ใช้รูปจาก references/ข้อ5.png ตัดเป็น 4 รูปให้หน่อย

> แก้คำชี้แจงบนหน้าปกเป็น: 1. ข้อสอบมี 30 ข้อ 2. เวลา 90 นาที

> วาดกราฟ y = x² ตั้งแต่ x = −2 ถึง 2 ใต้หัวข้อ 2.1

### ตรวจ PDF

ทุกครั้งที่ Claude แก้เสร็จ จะ build ให้เอง ไฟล์อยู่ที่ `build/main.pdf` ในโฟลเดอร์เอกสาร
(เช่น `math/01-real-numbers-solution/build/main.pdf`) เปิดดูแล้วติชมแบบระบุตำแหน่ง:

> หน้า 3 ข้อ 2 คำตอบที่ถูกคือข้อ 3 ไม่ใช่ข้อ 2

> หน้า 5 รูปใหญ่เกินไป ลดลงครึ่งหนึ่ง

ถ้า build ไม่ผ่าน เพราะเปิด PDF ค้างไว้ใน Foxit/Acrobat ให้ปิดไฟล์ก่อนแล้วสั่งใหม่

### ทำฉบับนักเรียน

เมื่อฉบับเฉลยเสร็จ (หรือแก้ไขเพิ่ม) สั่ง:

> สร้าง/อัปเดตฉบับนักเรียน math/01-real-numbers จาก math/01-real-numbers-solution แล้ว build ทั้งสองฉบับ

ห้ามแก้เนื้อหาในโฟลเดอร์ฉบับนักเรียนโดยตรง แก้ที่ฉบับเฉลยแล้วสั่งอัปเดตใหม่ทุกครั้ง

### บันทึกงาน

- จบแต่ละรอบให้สั่ง: **"อัปเดต progress ของเอกสารนี้"** รอบหน้า Claude จะรู้ว่าทำถึงไหนแล้ว
- เก็บงานขึ้น GitHub (Claude เลือก branch ของวิชาให้เอง เช่น `feat/math` และจะไม่ push เข้า `main`):
  > commit เอกสาร math/01-real-numbers ทั้งสองฉบับ แล้วเปิด pull request

### เคล็ดลับ

- **งานใหญ่** (ทั้งบท, หลายสิบข้อ) กด **Shift+Tab** เข้า plan mode ให้ Claude วางแผนให้ดูก่อนลงมือ
- **พิมพ์ `/clear`** เมื่อเริ่มบทใหม่หรือเปลี่ยนเอกสาร แล้วบอกชื่อโฟลเดอร์เอกสารอีกครั้ง
  (ความคืบหน้าเก็บไว้ใน `context/progress.md` ของแต่ละเอกสาร)
- **กด Esc** เพื่อหยุด Claude กลางคัน ถ้าเห็นว่ากำลังทำผิดทาง
- **ลากรูป/ภาพหน้าจอ** ลงในช่องพิมพ์ได้เลย เช่น ภาพหน้า PDF ที่ผิด พร้อมบอกว่าต้องแก้อะไร
- **อย่าให้เดาคำตอบ**: ข้อไหนต้นฉบับไม่ชัด ให้ Claude ถามหรือจดไว้
- อยากได้รูปแบบที่เทมเพลตยังไม่มี (กล่องแบบใหม่ หน้าแนวนอน ฯลฯ) ให้บอกเจ้าของเทมเพลต
  อย่าให้ Claude แก้โฟลเดอร์ `template/` หรือ `components/`

### โฟลเดอร์ในเอกสารที่เกี่ยวกับเรา

| โฟลเดอร์ | มีอะไร |
| --- | --- |
| `references/` | ไฟล์ต้นฉบับที่ให้ Claude ใช้ทำเนื้อหา |
| `content/` | เนื้อหาเอกสาร ไฟล์ละบท (Claude เขียน) |
| `images/` | รูปที่ใช้ในเอกสาร |
| `main.tex` | ชื่อเอกสาร หน้าปก และลำดับบท |
| `build/` | PDF ที่ได้ |

โฟลเดอร์อื่นคือตัวเทมเพลต ปล่อยให้ Claude ดูแล

---

## English

A template for Pixelmath course documents (notes, exercises, mock exams).
**You don't write LaTeX.** Claude Code writes all of it. Your job is to say what you want,
provide the source material, and review the PDF.

### What the template can do

- Cover page with instructions, table of contents, Pixelmath header/footer/watermark, automatic page numbers
- Chapters, sections, subsections, math formulas, bulleted and numbered lists
- Colour boxes for theorems or key formulas (with or without a title, any colour, images allowed)
- Pictures (with or without a caption), tables, diagrams/graphs drawn in code
- Multiple-choice questions with 4–5 choices (text, formulas or pictures), laid out automatically
- **Solution edition**: circles the correct choice, shows "วิธีทำ" boxes and an answer-key grid;
  **student edition**: hides all of that

**See the output:** [`build/main.pdf`](build/main.pdf) (student edition) and
[`build/main-solution.pdf`](build/main-solution.pdf) (solution edition)

### Where documents live

Each document is two folders inside a subject folder (`math/`, `physics/`, `chemistry/`, `drawing/`), e.g.

- `math/01-real-numbers-solution/`: **solution edition**; write and fix everything here.
- `math/01-real-numbers/`: **student edition**; Claude generates it from the solution edition. Never edit it directly.

### One-time setup

1. Install [VS Code](https://code.visualstudio.com/) (with the LaTeX Workshop extension),
   [Git](https://git-scm.com/), [MiKTeX](https://miktex.org/download) (choose "install missing
   packages automatically"), [Strawberry Perl](https://strawberryperl.com/) and
   [Claude Code](https://claude.com/claude-code).
2. Open the repo root folder in VS Code and start Claude Code **in the repo root** (always work from here).
3. Type:
   > Check whether this machine can build the LaTeX document in template/latex/portrait.
   > Install or tell me what's missing, then do a test build.
   > Then set up VS Code for this repo following template/latex/portrait/instructions/structure.md.

### Start a new document

1. Ask:
   > Create a new document math/01-real-numbers-solution from the template.
   > Set the cover title to "..." and the solution cover title to "... (เฉลย)".
2. Put the source files (PDFs, photos of problems, Word files) in that document's `references/`
   folder, e.g. `math/01-real-numbers-solution/references/`.

### Working with Claude

**Name the document folder in the first message of every session**, then work one chapter or
section at a time and name the source file and pages. Example prompts:

> In math/01-real-numbers-solution, write chapter 1 "Real numbers" from references/old-sheet.pdf pages 1–6.
> Put key theorems in colour boxes.

> Add the end-of-chapter exercises from references/problems.pdf questions 1–20, with answers and solutions.
> If the source has no answer for a question, don't guess; note that it has no answer yet.

> Question 5 has picture choices; cut references/q5.png into 4 pictures and use them.

> Change the cover instructions to: 1. 30 questions 2. 90 minutes

> Draw the graph of y = x² from x = −2 to 2 under section 2.1

### Check the PDF

Claude builds after every change. The PDF is `build/main.pdf` inside the document folder
(e.g. `math/01-real-numbers-solution/build/main.pdf`). Open it and give feedback with locations:

> Page 3, question 2: the correct answer is 3, not 2.

> Page 5: the picture is too big, halve it.

If the build fails because the PDF is open in Foxit/Acrobat, close it and ask again.

### Make the student edition

When the solution edition is done (or changed), ask:

> Create/update the student edition math/01-real-numbers from math/01-real-numbers-solution and build both.

Never edit content in the student folder directly; fix the solution folder and regenerate.

### Save your work

- At the end of each session ask: **"update this document's progress"**, so the next session knows where you stopped.
- Push to GitHub (Claude picks the subject branch, e.g. `feat/math`, and never pushes to `main`):
  > Commit both editions of math/01-real-numbers and open a pull request.

### Tips

- **Big tasks** (a whole chapter, dozens of questions): press **Shift+Tab** for plan mode so Claude shows a plan first.
- **Type `/clear`** when starting a new chapter or switching documents, then name the document folder again
  (progress lives in each document's `context/progress.md`).
- **Press Esc** to stop Claude if it's heading the wrong way.
- **Drag images/screenshots** into the prompt, e.g. a screenshot of a wrong page plus what to fix.
- **Never let it guess answers**: unclear questions should be asked about or noted.
- Need something the template can't do yet (a new box style, landscape pages, ...)? Tell the template owner;
  don't let Claude edit `template/` or `components/`.

### Folders inside a document you care about

| Folder | Contents |
| --- | --- |
| `references/` | Source files Claude builds the content from |
| `content/` | Document text, one file per chapter (Claude writes it) |
| `images/` | Pictures used in the document |
| `main.tex` | Titles, cover and chapter order |
| `build/` | The output PDF |

Everything else is the template itself; leave it to Claude.

Template version and history: [`CHANGELOG.md`](CHANGELOG.md).
