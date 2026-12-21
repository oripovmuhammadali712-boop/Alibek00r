# KaliopOS

O'z dizayniga ega operatsion tizim. Ikki ko'rinishda chiqadi:

| Fayl | Nima |
|---|---|
| `KaliopOS-1.0-amd64.iso` | **Fleshkadan yuklanadigan haqiqiy tizim** (Linux yadrosi ustida). Kompyuter yoqilganda to'g'ridan-to'g'ri KaliopOS ochiladi. |
| `KaliopOS-…-nsis.exe` | Windows uchun o'rnatuvchi |
| `KaliopOS-…-portable.exe` | Windows'da o'rnatmasdan ochiladi |

Tayyor fayllar: **Releases** bo'limida (o'ng tomonda). Har safar `main` ga kod yuborilganda GitHub Actions hammasini o'zi qaytadan yig'adi (~30 daqiqa).

## Fleshkaga yozish
1. 4 GB yoki kattaroq fleshka oling (undagi hamma narsa o'chadi).
2. [Rufus](https://rufus.ie) yoki [balenaEtcher](https://etcher.balena.io) ni oching, `KaliopOS-1.0-amd64.iso` ni tanlang va fleshkaga yozing.
3. Kompyuterni qayta yoqib, Boot menyusidan fleshkani tanlang (odatda **F12**, **F11**, **F9** yoki **Esc**).
4. Agar ochilmasa, BIOS/UEFI sozlamalarida **Secure Boot** ni o'chiring.

Tizim kompyuterning diskiga tegmaydi — fleshka chiqarilsa, kompyuter avvalgidek Windows bilan ochiladi.
Sozlamalar qayta yoqilganda ham saqlanishi uchun fleshkani [Ventoy](https://www.ventoy.net) bilan "persistence" rejimida yozish mumkin.

## Tizim ichida
- **Wi-Fi:** Kompyuter boshqaruvi → Tarmoq → "Wi-Fi tarmoqlari".
- **Linux terminali:** Win+X menyusida.
- **O'chirish / qayta yuklash:** haqiqatan kompyuterni o'chiradi / qayta yuklaydi.

## Tuzilishi
- `web/index.html` — KaliopOS interfeysi
- `app/` — Electron qobig'i (`main.js`, `preload.js`, `sysos.js` — haqiqiy tizim ma'lumotlari)
- `iso/` — Debian live-build sozlamalari (cage + KaliopOS)
- `.github/workflows/build.yml` — avtomatik yig'ish
