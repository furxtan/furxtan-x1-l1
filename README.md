<p align="center"><img src="gorseller/FURXTAN_LOGO_SECILEN_H1.png" width="420" alt="FURXTAN logosu"></p>

# FURXTAN X1 ve L1 — kendi 3D yazıcım ve lazer kazıyıcım

> **Geliştirici: furxtan · Powered by furxtan**

**English summary:** FURXTAN X1 is a large-format IDEX 3D printer I am building on the open RatRig V-Core 4.1 IDEX 500 design, together with two QuattroBox V2 filament dryers. FURXTAN L1 is a 12 V laser engraver build based on a NEJE A40640 module with an MKS DLC32 controller. The project covers mechanical adaptation (parametric OpenSCAD toolhead mounts), firmware setup (RatOS 2.1 / Klipper on a Raspberry Pi 4 with my own override config), a full bill of materials, international sourcing from suppliers in China and Türkiye with a written error-check routine, and my own FURXTAN logo family. Status: parts sourcing and pre-assembly; the machine is not built yet.

---

## Proje nedir?

| Parça | Açıklama |
|---|---|
| **FURXTAN X1** | RatRig V-Core 4.1 IDEX 500 tabanlı, iki bağımsız kafalı (IDEX) büyük hacimli 3D yazıcı. Kafa: BIQU H2 V2S Lite Revo. Ana kart: BTT Octopus Max EZ. |
| **QuattroBox V2 ×2** | Filament kurutucu kutular (PETG/ASA/ABS için). |
| **FURXTAN L1** | NEJE A40640 12 V lazer modülü, MKS DLC32 kartı ve TMC2209 sürücülerle lazer kazıyıcı. |

## Benim yaptıklarım

1. **Tasarım uyarlaması:** BIQU H2 V2S Lite Revo kafasını MGN12H lineer raya bağlayan, parametrik OpenSCAD tutucu tasarımları (`tasarim/mount1.scad`, `tasarim/mount2.scad` — ikincisi parçaları ayrı ayrı gösteren patlatılmış görünüm). Metal kesim ve CNC parçaları için teknik paket hazırlandı.
2. **Yazılım (firmware):** Raspberry Pi 4 üzerine RatOS 2.1 kuruldu ve güncellendi; Klipper için kendi ayar dosyam (`yazilim/furxtan-overrides.cfg`): ısıl bekleme (heatsoak), kabin ısıtma/filtre değişkenleri, 3 bölge LED ve kapı sensörü makroları, soğutma makrosu, ilk hız sınırları. Her satır "kaynaktan doğrulandı / proje kararı / parça gelince doldurulacak" diye etiketli; bilinmeyen pin değerleri uydurulmadı.
3. **Teknik kararlar:** ör. EBB36 Gen2 kafa kartının RatOS 2.1'de desteklenmediği ve EBB42 Gen2 pinlerinin farklı olduğu kaynaktan tespit edildi; yanlış seçimin ısıtıcıyı yanlış pine bağlayacağı belgelendi ve güvenli seçenek önerildi.
4. **Malzeme listesi ve tedarik:** resmî BOM'a göre ana liste, en ucuz kaynak karşılaştırması, ağırlık ve navlun bütçesi, taşımacı karşılaştırması, sipariş zaman planı (Excel tabloları). Çin'deki 20'den fazla tedarikçi ve Türkiye'deki satıcılarla yazışma; ödeme yalnız güvenceli sistemle ve kullanıcı tarafından.
5. **"KURAL H" hata denetimi:** her görevden sonra her rakamın ve kararın kaynağa karşı yeniden kontrol edildiği, bulunan hataların bir hata-düzeltme raporuna yazıldığı yazılı çalışma yöntemi.
6. **Tedarik otomasyonu prototipi:** tedarikçi mesajlarını okuyup kayıt tutan küçük bir Python ajanı (~576 satır). Sipariş verme ve ödeme kod kuralıyla yasak.
7. **Marka:** FURXTAN logo ailesi (işaret, yazı, yatay/dikey yerleşimler, X1 ve L1 alt markaları, katmanlı Illustrator dosyaları, isim plakası).

## Görseller

| | |
|---|---|
| <img src="gorseller/FURXTAN_X1_L1_logolar_v1.png" width="380"> | <img src="gorseller/FURXTAN_KATMANLI_ONIZLEME.png" width="380"> |
| <img src="gorseller/FURXTAN_altinda_X1_yazili_acik_2048px.png" width="380"> | <img src="gorseller/FURXTAN_altinda_L1_yazili_acik_2048px.png" width="380"> |

## Durum

- Parça tedariki ve ön montaj aşamasında; yazıcı henüz monte edilmedi, baskı yapılmadı.
- Firmware kurulu, ancak kart ve kafa bağlantıları parçalar gelince tamamlanacak.

## Klasördekiler

```
furxtan-x1-l1/
├─ README.md
├─ gorseller/   kendi logo ve önizleme görsellerim
├─ tasarim/     parametrik OpenSCAD kafa tutucuları
└─ yazilim/     Klipper/RatOS ayar dosyası (taslak)
```

## Yayınlanmayacaklar (bilerek dışarıda)

- RatRig, QuattroBox, BIQU gibi **üçüncü taraf STL/STEP/DXF dosyaları** (kendi lisanslarıyla kendi sitelerinde duruyor; bağlantı verilebilir).
- Tedarikçi yazışmaları, adresler, telefonlar, sipariş tutarları ve kişisel kargo bilgileri.
- Devir/tarihçe belgeleri (kişisel ve ticari bilgi içeriyor).

---

**Geliştirici: furxtan · Powered by furxtan**
