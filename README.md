<p align="center"><img src="gorseller/FURXTAN_LOGO_SECILEN_H1.png" width="420" alt="FURXTAN logosu"></p>

# FURXTAN X1 ve L1 — kendi 3D yazıcım ve lazer kazıyıcım

> **Geliştirici: furxtan · Powered by furxtan**

**English summary:** FURXTAN X1 is a large-format IDEX 3D printer I am building on the open RatRig V-Core 4.1 IDEX 500 design, together with two QuattroBox V2 filament dryers. FURXTAN L1 is an enclosed 12 V laser cutter/engraver based on a NEJE A40640 module; its v1.0 design is finished and the controller board is still to be chosen. The project covers mechanical adaptation (parametric OpenSCAD toolhead mounts), firmware setup (RatOS 2.1 / Klipper on a Raspberry Pi 4 with my own override config), a full bill of materials, international sourcing from suppliers in China and Türkiye with a written error-check routine, and my own FURXTAN logo family. Status (23 Dec 2026): parts are being collected; neither machine is assembled yet. L1 will be finished first.

---

## Neden?

Büyük parçaları ve iki malzemeyi birlikte basabilen, kapalı kabinli bir yazıcıyı hazır almak yerine açık bir tasarımı temel alıp kendim kurmak istedim. Böylece mekanik, elektronik ve yazılım tarafını da öğreniyorum. Lazer makinesi ince ahşap, karton ve deri işleri için.

## Proje nedir?

| Parça | Açıklama |
|---|---|
| **FURXTAN X1** | RatRig V-Core 4.1 IDEX 500 tabanlı, iki bağımsız kafalı (IDEX) 3D yazıcı. Baskı hacmi 500×500×500 mm, kapalı kabin. Kafa: BIQU H2 V2S Lite Revo. Ana kart: BTT Octopus Max EZ. |
| **QuattroBox V2 ×2** | Filament kurutucu kutular (PETG/ASA/ABS için). |
| **FURXTAN L1** | NEJE A40640 12 V modüllü, kapalı kasalı lazer kesici/kazıyıcı. Kasa 560×640×355 mm, çalışma alanı yaklaşık 347×441 mm. İnce ahşap, MDF, karton, deri ve koyu akrilik için; metal ve şeffaf akrilik kesemez. Kontrol kartı (MKS DLC32 ya da Arduino UNO + CNC Shield) henüz kesinleşmedi. |

## Benim yaptıklarım

1. **Tasarım uyarlaması:** BIQU H2 V2S Lite Revo kafasını MGN12H lineer raya bağlayan, parametrik OpenSCAD tutucu tasarımları (`tasarim/mount1.scad`, `tasarim/mount2.scad` — ikincisi parçaları ayrı ayrı gösteren patlatılmış görünüm). Metal kesim ve CNC parçaları için teknik paket hazırlandı.
2. **Yazılım (firmware):** Raspberry Pi 4 üzerine RatOS 2.1 kuruldu ve güncellendi; Klipper için kendi ayar dosyam (`yazilim/furxtan-overrides.cfg`): ısıl bekleme (heatsoak), kabin ısıtma/filtre değişkenleri, 3 bölge LED ve kapı sensörü makroları, soğutma makrosu, ilk hız sınırları. Her satır "kaynaktan doğrulandı / proje kararı / parça gelince doldurulacak" diye etiketli; bilinmeyen pin değerleri uydurulmadı.
3. **Teknik kararlar:** ör. EBB36 Gen2 kafa kartının RatOS 2.1'de desteklenmediği ve EBB42 Gen2 pinlerinin farklı olduğu kaynaktan tespit edildi; yanlış seçimin ısıtıcıyı yanlış pine bağlayacağı belgelendi ve güvenli seçenek önerildi.
4. **Malzeme listesi ve tedarik:** resmî BOM'a göre ana liste, en ucuz kaynak karşılaştırması, ağırlık ve navlun bütçesi, taşımacı karşılaştırması, sipariş zaman planı (Excel tabloları). Çin'deki ve Türkiye'deki satıcılarla yazışma. Ödemeleri yalnız ben, güvenceli sistemle yapıyorum.
5. **"KURAL H" hata denetimi:** her görevden sonra her rakamın ve kararın kaynağa karşı yeniden kontrol edildiği, bulunan hataların bir hata-düzeltme raporuna yazıldığı yazılı çalışma yöntemi.
6. **Tedarik otomasyonu prototipi:** tedarikçi mesajlarını okuyup kayıt tutan küçük bir Python ajanı (~576 satır). Sipariş verme ve ödeme kod kuralıyla yasak.
7. **Marka:** FURXTAN logo ailesi (işaret, yazı, yatay/dikey yerleşimler, X1 ve L1 alt markaları, katmanlı Illustrator dosyaları, isim plakası).

## Görseller

| | |
|---|---|
| <img src="gorseller/FURXTAN_X1_L1_logolar_v1.png" width="380"> | <img src="gorseller/FURXTAN_KATMANLI_ONIZLEME.png" width="380"> |
| <img src="gorseller/FURXTAN_altinda_X1_yazili_acik_2048px.png" width="380"> | <img src="gorseller/FURXTAN_altinda_L1_yazili_acik_2048px.png" width="380"> |

## Durum

*Son güncelleme: 23.12.2026. İki makine de henüz monte edilmedi; baskı ya da kesim yapılmadı.*

| | X1 (3D yazıcı) | L1 (lazer) |
|---|---|---|
| **Elde** | Ana kart, motor sürücüleri, kafa kartları, Raspberry Pi 4, iki baskı kafası, ısıtıcı tabla, raylar, kesilmiş profiller | Lazer modülü (kutusunda), profiller |
| **Eksik** | Motorlar, güç kaynakları, metal plakalar, X kirişi, Z milleri, kablolar, şebeke tarafı güvenlik parçaları | Miller, rulmanlar, kayış, motorlar, kontrol kartı, güç kaynağı, güvenlik parçaları, baskı parçaları ve sac kesimi |
| **Yazılım / tasarım** | RatOS kuruldu ve açılıyor; kalan ayarlar parçalar takılınca yapılacak | v1.0 tasarımı bitti, 15 baskı dosyası hazır |

Sıra: önce L1, sonra tek renk basabilen X1, en son filament kurutucular.

**Montajdan önce çözülecekler:** lazer dalga boyuna uygun EN 207 gözlük, elektrik girişinin akım sınıfının yükseltilmesi, 55 °C kabin sıcaklığının doğrulanması (henüz hedef), arka taban plakası ölçüsünün son kontrolü.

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
