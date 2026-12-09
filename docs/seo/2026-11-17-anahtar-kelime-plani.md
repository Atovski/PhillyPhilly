# Philly Philly: anahtar kelime ve sayfa planı

17 Kasım 2026. Durum (9 Aralık): **A, D ve F yapıldı, yayın onayı bekliyor**; C kısmen, B ertelendi, E sahibinden bilgi bekliyor. Bu dosya `seo/keyword-plan` dalında durur. Onaylanan her paket bu dalda yapılır, beğenilirse `main`'e alınır ve canlıya çıkar.

Bu plan 6 Kasım tarihli SEO raporunun ([Claude Doc](https://claude.ai/artifact/LhpsQUViwxV2UNfrSNPopu)) devamıdır. O raporda anahtar kelime tablosu ve 15 sayfa taslağı zaten var. Burada üç şey yeni: 16–17 Kasım'da toplanan arama verisi, sitenin artık güncel sürümde yayında olması ve işin onaylanabilir paketlere bölünmesi.

## 0. 9 Aralık durumu

Search Console (Birleşik Krallık, 15 Kasım – 7 Aralık): 52 tıklama, 2,53 bin gösterim, %2,1 tıklama oranı, ortalama sıra 10,5. 1 Aralık dökümünde kiralama aramalarının çoğu 2. sayfa ve gerisindeydi: en büyük grup "wedding catering truck/van" + Middlesex/London (155 gösterim, sıra 16–37), ardından maliyet soruları (sıra 9–31), "christmas food truck" (sıra 4–11) ve doğum günü aramaları (sıra 1–8).

Bu dalda yapılanlar (her biri ayrı commit):

- **Paket A:** başlıklar, açıklamalar, H1'ler, "food van" ve "catering van" ifadeleri, sayfalar arası linkler. Düğün sayfasına Middlesex ve aramalarda çıkan Londra semtleri eklendi. Maliyet rehberine düğün, 100 kişi, 2 saat, food van ve kiralama soruları eklendi.
- **Paket C (kısmen):** maliyet rehberi soruları pazar aralığıyla (£8–25) cevaplıyor. Sahibinin fiyatları kullanıcının isteğiyle siteye eklenmedi; eklenince "from £X" satırları açılır.
- **Paket D:** `/evening-wedding-food/` rehberi yayına hazır, her sayfanın altbilgisinden linkli.
- **Paket F:** nginx sıkıştırma (gzip), HTTP/2, sunucu sürümünü gizleme, markalı 404 sayfası. Sitemap tarihleri artık her sayfanın son commit tarihi. Sunucuda `server-setup.sh` bir kez daha çalıştırılmalı.
- **Dönüşüm:** telefonda sabit "Call us / Get a quote" çubuğu. İç sayfaların üst bölümündeki butonlar sarı yazılıydı (turuncu üstünde okunmuyordu), düzeltildi.

Bekleyenler: Paket B (Search Console izleniyor), Paket E (çalışılan mekan ve kasaba adları), sahibinin fiyatları (C), site dışı işler (Business Profile kategorileri, kiralama müşterilerinden yorum, pazar yeri profilleri ve linkler).

## 1. Hedef

"Food truck hire", "food van hire" ve bunların düğün, parti, kurumsal etkinlik ve bölge varyasyonlarında Google'ın ilk sayfasına çıkmak, bu aramalardan teklif talebi almak.

Kapsam dışı: araç satın alma ya da boş araç kiralama aramaları ("food truck for sale", "empty food truck hire"), burger van aramaları (menüde burger yok) ve hizmet bölgesi dışındaki şehirler.

### Öncelik sırası (18 Kasım güncellemesi)

Hedef netleşti: marka aramaları dert değil, amaç reklamsız, doğal aramadan teklif talebi almak. Buna göre sıra şöyle:

1. **Google Business Profile.** "near me" ve "london" içeren kiralama aramalarında Google, normal sonuçların üstünde harita listesini gösterir. Bu listeye siteyle değil profille girilir. Profil şu an "Cheesesteak restaurant" olarak kayıtlı ve kiralama aramalarında çıkmıyor. Ek kategoriler (Mobile caterer, Caterer), hizmet listesi, kiralama müşterilerinden yorum.
2. **Paket A.** Sahibinden bilgi gerektirmeyen site içi düzeltmeler: başlıklar, "food van" ifadesi, sayfalar arası linkler.
3. **Pazar yeri ve dizin profilleri, site linkleri.** Kiralama aramalarının ilk sayfasını bu siteler tutuyor. Hem doğrudan talep getirir hem siteye otorite kazandırır.
4. **Paket C ve D.** Kazanılabilir aramalar: fiyat soruları ve düğün akşam yemeği. C için fiyat bilgisi gerekir.
5. **Paket E**, gerçek bölge kanıtı geldikçe.
6. **Paket B ertelendi.** 18 Kasım'da ana sayfa "philly cheesesteak catering london" aramasında 1. sıraya çıktı. Aynı aramaya ayrı bir sayfa açmak ana sayfayla yarışabilir. Search Console'da birkaç hafta izlenir, sonra karar verilir.
7. **Paket F**, herhangi bir sunucu işiyle birlikte.

## 2. İnsanlar bu hizmeti nasıl arıyor

Kaynak: Google'ın Birleşik Krallık arama önerileri. 180 başlangıç ifadesinden 1.326 öneri toplandı, yabancı şehirler ve satın alma aramaları ayıklanınca 900 kaldı. Ham liste: `docs/seo/data/google-suggestions-uk-2026-11-17.txt`.

Bu veri hangi ifadelerin gerçekten arandığını gösterir, ayda kaç kez arandığını göstermez. Hacim için bölüm 7'deki Keyword Planner adımı gerekli.

### 2.1 Birleşik Krallık'ta kullanılan kelime "food van"

"food truck hire" ile başlayan 153 önerinin 47'si Birleşik Krallık'tan, 66'sı Avustralya ve Yeni Zelanda'dan bir yer adı içeriyor. "food van hire" ile başlayan 117 önerinin 75'i Birleşik Krallık'tan, yalnızca 19'u Avustralya ve Yeni Zelanda'dan. Yani yerel kiralama aramalarında İngilizler "food van" yazıyor.

6 Kasım raporundaki Google Trends ölçümü de aynı yönde: "food van hire", "food truck hire"dan yaklaşık 1,6 kat fazla aranıyor.

Sitede "food truck hire" 38 kez, "food van" 2 kez geçiyor. "catering van" hiç geçmiyor.

### 2.2 Arama kalıpları

| Kalıp | Örnek aramalar | Sitede karşılığı |
|---|---|---|
| Hizmet + etkinlik | food van hire for weddings, food truck hire for parties, food van hire for events, food truck hire for kids party, food truck hire for business | Etkinlik sayfaları var, "food van" ifadesi eksik |
| "for" ile etkinlik | food truck for wedding, food van for party, food truck for corporate events, food truck for office party, food truck for engagement party, food truck for graduation party | Düğün, parti, kurumsal var. Nişan ve mezuniyet yok |
| Hizmet + yer | food van hire london, food van hire essex / kent / surrey / hertfordshire / buckinghamshire / bedfordshire / hampshire / oxfordshire / milton keynes, food truck hire east london / south london | Tek bir "areas" sayfası var |
| "near me" | food van hire near me, wedding food vans near me, party food van near me | Kelimeyle hedeflenmez. Google Business Profile ve yorumlar belirler |
| Fiyat | food van hire cost, food truck wedding cost, how much does it cost to hire a food truck for 100 people / for 2 hours / for a wedding, food truck minimum spend | Maliyet rehberi var, kendi fiyatlarımız yok |
| Düğün akşam yemeği | wedding evening food ideas, wedding evening food van, wedding evening food how many to cater for, late night wedding food truck | Düğün sayfasında kısmen. Rehber sayfası yok |
| Çoğul ve "for hire" | wedding food vans, party food vans, food vans for hire, street food van for wedding | Bu yazımlar sitede yok |
| Yemek türü | loaded fries van hire, philly cheesesteak catering, cheesesteak catering near me, american food truck | Menüde var, ayrı sayfası yok |
| Helal | food truck hire halal, philly cheesesteak london halal, halal food truck hire | Sitede hiç geçmiyor. Sahibinin cevabına bağlı |
| Sokak yemeği | street food catering london, wedding street food, street food hire for parties | Sitede 2 kez geçiyor |

Etkinlik türüne göre öneri sayısı: parti 38, düğün 37, genel "event" 26, iş ve kurumsal 16, doğum günü 12.

### 2.3 Üst sıradakiler başlıkta ne yazıyor

17 Kasım'da ilk sayfada görülen başlıklar:

- "Food Truck Hire London | Corporate & Event Catering" (heyspud.co.uk)
- "KK Catering: Mobile Catering Vans & Street Food Hire UK"
- "Mobile Food Van Catering" (foodtruckcatering.co.uk)
- "Best Food Vans & Trucks For Hire Hyde Park, London" (Add to Event)
- "Food Vans & Trucks for Hire in Canterbury" (Poptop)
- "Catering Van Hire Enfield" (foodvancatering.co.uk)
- "Greater London Street Food Van Hire" (bearsstreetfood.co.uk)

Ortak noktaları: "van" ve "truck" kelimelerini birlikte kullanıyorlar ve çoğunun yer adlı sayfaları var.

## 3. Bugünkü durum

Site 16 Kasım'a kadar 31 Ekim sürümünü yayınlıyordu. Aşağıdaki sıralamalar Google'ın yeni sürümü görmesinden önceki durumdur.

| Arama (Google UK, 16–17 Kasım) | Durum |
|---|---|
| philly cheesesteak london | İlk sayfa, 4–6. sıra. Çıkan sayfa: ana sayfa |
| philly cheesesteak catering london | Instagram hesabımız 1. sırada, site yok |
| food truck hire london | İlk sayfada yok |
| food van hire london | İlk sayfada yok |
| wedding food truck hire london | İlk sayfada yok |
| food van hire for party london | İlk sayfada yok |
| corporate food truck catering london | İlk sayfada yok |
| christmas party food truck hire london | İlk sayfada yok |
| philly philly london (marka) | Site üst sıralarda yok |

18 Kasım tekrar kontrolü (bir gün önce ana sayfa için indexleme istendi):

| Arama | Durum |
|---|---|
| philly cheesesteak catering london | **1. sıra**, ana sayfa |
| philly cheesesteak london | Görünen sonuçlarda yok |
| philly philly london, philly philly food truck | Site yok, Business Profile kartı çıkıyor |
| food van hire london, food truck hire london, wedding food van hire, food truck hire for parties london, street food catering london, food van hire essex, corporate food truck catering london, food truck hire cost london | Yok |

Kontrol İngiltere dışından yapılıyor ve Google sayfa başına 2–8 sonuç gösteriyor. Sıralar günden güne oynar, yön olarak okunmalı.

Sayfa içi SEO temiz: 17 sayfanın hepsinde özgün başlık, açıklama, tek H1, canonical ve yapısal veri var.

6 Kasım planından tamamlananlar: alan adı yenileme, teklif formu, Tag Manager ve GA4, Search Console ve sitemap, şirket bilgileri, takvim. Tamamlanmayanlar bu planın paketleridir.

## 4. Yaklaşım

Üç yol değerlendirildi:

1. **Mevcut sayfalarda iki kelimeyi birlikte kullanmak (seçilen).** Her etkinlik sayfası hem "food truck" hem "food van" aramasına cevap verir. Sayfalar birbiriyle yarışmaz, mevcut sıralama korunur.
2. "Food van hire" için ayrı sayfalar açmak. Aynı içeriğin iki kopyası olur, Google ikisini de zayıf görür. Elendi.
3. Her ilçe için ayrı sayfa (foodvancatering.co.uk modeli, yüzlerce benzer sayfa). Kısa vadede sıralama getirebilir, ancak Google'ın toplu içerik politikasına takılma riski var ve gerçek yerel kanıt olmadan inandırıcı değil. Elendi. Yerine az sayıda, gerçek mekan ve etkinlik içeren bölge sayfası önerildi (Paket E).

## 5. Anahtar kelime ve sayfa eşlemesi

Her sayfa tek bir arama niyetine cevap verir.

| Sayfa | Ana ifade | Eklenecek ikincil ifadeler |
|---|---|---|
| `/` | food truck hire london | food van hire london, street food catering london, mobile catering london, philly cheesesteak food truck |
| `/private-parties/` | food truck hire for parties london | food van hire for party, party food van, food truck for birthday party, kids party, engagement party, house party |
| `/weddings/` | wedding food truck hire london | food van hire for weddings, wedding food vans, wedding evening food van, wedding street food |
| `/corporate-events/` | corporate food truck catering london | food truck for corporate events, office party, food van hire for business, street food catering |
| `/christmas-party-catering/` | christmas party food truck hire london | office christmas party catering, food truck for christmas party |
| `/food-truck-hire-cost/` | food truck hire cost london | food van hire cost, how much to hire a food truck for a wedding / 100 people / 2 hours, minimum spend |
| `/festivals-organisers/` | street food traders for festivals | festival food traders, food truck for festival / market |
| `/areas-we-cover/` | food truck hire essex, kent, surrey | food van hire + county adları, east london, south london |
| `/menu/` | philly cheesesteak london | loaded fries, american street food |
| `/philly-cheesesteak-catering/` (yeni) | philly cheesesteak catering london | cheesesteak catering, philly cheesesteak food truck hire, loaded fries van hire |
| `/evening-wedding-food/` (yeni) | evening wedding food ideas | wedding evening food van, how many to cater for, cost, timing |

## 6. Paketler

Her paket ayrı onaylanır ve ayrı commit olarak bu dalda yapılır.

### Paket A: başlık, H1 ve ifade güncellemeleri

Sahibinden bilgi gerekmez. Mevcut sayfalarda yapılır, yeni sayfa açılmaz.

| Sayfa | Şimdiki başlık | Önerilen başlık |
|---|---|---|
| `/` | Food Truck Hire London \| Philly Cheesesteak Catering \| Philly Philly | Food Truck & Van Hire London \| Philly Cheesesteak Catering |
| `/private-parties/` | Food Truck Hire for Parties in London \| Birthdays & Private Events | Food Truck & Food Van Hire for Parties in London |
| `/weddings/` | Wedding Food Truck Hire London \| Evening Wedding Food \| Philly Philly | Wedding Food Truck & Van Hire London \| Evening Wedding Food |
| `/corporate-events/` | Corporate Event Catering London \| Office Party Food Truck Hire | Corporate Food Truck Catering London \| Office Events |
| `/christmas-party-catering/` | Christmas Party Food Truck Hire London \| Office & Private Parties | Christmas Party Food Truck Hire London \| Office Parties |
| `/food-truck-hire-cost/` | How Much Does It Cost to Hire a Food Truck in London? (2026 Guide) | Food Truck & Van Hire Cost London: 2026 Prices Per Head |
| `/festivals-organisers/` | Street Food Trader for Festivals, Concerts & Markets \| Philly Philly | Street Food Trader for Festivals & Markets \| Philly Philly |
| `/areas-we-cover/` | Food Truck Hire Areas \| London, Essex, Kent, Surrey & Hertfordshire | Food Truck & Van Hire in London, Essex, Kent & Surrey |
| `/menu/` | Menu & Prices \| Philly Cheesesteaks & Loaded Fries \| Philly Philly London | Menu & Prices \| Philly Cheesesteaks & Loaded Fries |
| `/faq/` | Food Truck Hire FAQs \| Space, Power, Cost & Travel \| Philly Philly | Food Truck Hire FAQs: Space, Power, Cost & Travel |

Başlıkların hepsi 60 karakterin altında, Google'da kesilmez. Ana sayfa başlığında "Philly Cheesesteak" ifadesi korunuyor, çünkü tek ilk sayfa sıralamamız bu sayfadan geliyor.

H1 değişiklikleri:

- `/`: "Food truck hire in London" → "Food truck and food van hire in London"
- `/weddings/`: "…in London" → "Wedding food truck hire in London and the South East"
- `/corporate-events/`: "Corporate event catering in London" → "Corporate food truck catering in London"
- `/festivals-organisers/`: "A street food trader who does not create work for you" → "Street food trader for festivals, markets and concerts"
- `/faq/`: "Frequently asked questions" → "Food truck hire FAQs"

Metin değişiklikleri:

- Ana sayfa, parti, düğün ve kurumsal sayfaların giriş paragrafına "food van" ifadesi doğal biçimde eklenir. Sayfa başına 2–4 kullanım, anahtar kelime doldurma yok.
- Kurumsal ve festival sayfalarına "street food catering" eklenir.
- Parti sayfasına doğum günü, çocuk partisi, nişan ve ev partisi için kısa bir bölüm eklenir.
- Açıklamalar (meta description) 6 Kasım raporundaki 155 karakterlik sürümlerle değiştirilir.
- Sayfalar arası linkler: her etkinlik sayfasından maliyet rehberine, bölgelere ve menüye; bölgeler sayfasından her etkinlik sayfasına.

### Paket B: `/philly-cheesesteak-catering/` sayfası

**18 Kasım: ertelendi.** Ana sayfa bu aramada 1. sıraya çıktı, ayrı sayfa onunla yarışabilir. Search Console'da birkaç hafta izlenir. Ana sayfa yerini korursa bu sayfa "philly cheesesteak food truck hire" ve "loaded fries van hire" aramalarına göre yeniden tasarlanır.

İlk değerlendirme (17 Kasım): En hızlı kazanım. Bu aramada Instagram hesabımız 1. sırada, en yakın rakip (Griddle Guys) tek sayfalık zayıf bir site, bizim sitemiz ise yok. Sayfaya loaded fries bölümü de eklenir: "loaded fries van hire" aramasında ilk sayfa genel pazar yeri sayfalarıyla dolu. Taslağı 6 Kasım raporunda hazır.

### Paket C: maliyet rehberini güçlendirmek

Önerilerdeki soru kalıplarına birebir cevap: 100 kişi için, 2 saat için, düğün için, minimum harcama. **Sahibinden kişi başı fiyat ve minimum harcama gerekir.** Fiyat olmadan bu paket yarım kalır.

### Paket D: `/evening-wedding-food/` rehberi

Çiftler Ocak ayında plan yapar. Aralık bitmeden yayında olmalı. Kaç kişilik sipariş verilir, saat kaçta servis edilir, maliyeti nedir sorularına cevap verir ve düğün sayfasına yönlendirir.

### Paket E: bölge sayfaları

Önce `/areas-we-cover/` sayfası county bölümleriyle genişletilir. Ardından en fazla dört ayrı sayfa: Essex, Kent, Surrey, Hertfordshire. **Her sayfa için sahibinden o bölgede yapılmış gerçek etkinlik ya da mekan adı gerekir.** Kanıtsız bölge sayfası açılmaz.

### Paket F: teknik

Sunucuda sıkıştırma (gzip) ve HTTP/2. Sunucuda kurulum komutunun bir kez daha çalıştırılması gerekir.

### Site dışı işler (kod değil)

Kıyaslanan aramalarda üst sıraları pazar yerleri tutuyor. Sayfa düzenlemeleri tek başına "food truck hire london" gibi genel aramaları kazandırmaz, otorite de gerekir.

- KERB ve Togather profillerine site linki eklenmesini istemek.
- Add to Event, Poptop, Hitched ve Bridebook profilleri açmak. Bu siteler zaten ilk sayfada, oradan da talep gelir.
- Google Business Profile: ek kategoriler (Mobile caterer, Caterer), hizmet listesi, haftalık fotoğraf.
- Kiralama yapan müşterilerden Google yorumu istemek. Şu anki 15 yorumun hepsi sokak satışından.

## 7. Ölçüm

1. **Search Console.** Veri hazır olunca Performance raporundan gerçek gösterim ve tıklama rakamları alınır. Başlangıç değeri olarak kaydedilir.
2. **Keyword Planner.** Google Ads hesabı artık var. Tools → Planning → Keyword Planner → "Get search volume and forecasts". `docs/seo/keyword-planner-listesi.txt` dosyasındaki listeyi yapıştır, konum olarak United Kingdom seç, sonucu CSV olarak indir. Bu, paketlerin öncelik sırasını gerçek hacimle doğrular.
3. **Sıralama kontrolü.** Bölüm 3'teki aramalar Aralık ortasında ve Ocak ortasında tekrar kontrol edilir.

## 8. Beklenti

- Niş ve uzun aramalar (cheesesteak catering, fiyat soruları, akşam yemeği rehberi): birkaç hafta ile 2–3 ay.
- Etkinlik türü aramaları (parti, düğün, kurumsal + london): 3–6 ay, site dışı işlerle birlikte.
- Genel aramalar (food truck hire london, food van hire london): 6–12 ay. Bu süre tahmindir, garanti değildir.

Kiralama aramaları Ocak–Temmuz arasında yükseliyor, Kasım ve Aralık en sakin aylar. Business Profile, Paket A ve Paket D'nin Ocak'tan önce yayında olması bu yüzden önemli.

Hacim de küçük: Keyword Planner'a göre düğün aramaları İngiltere genelinde ayda 100–1.000 arası. Doğal aramadan gelen talep, sezonda ayda birkaç teklif düzeyinde başlar. Bu bir tahmindir. Asıl ölçü, formdaki "How did you hear about us?" cevaplarında "Google" seçeneğinin ne sıklıkla işaretlendiği olacak.

## 9. Sahibinden beklenen bilgiler

| Bilgi | Hangi paketi açar |
|---|---|
| Kişi başı fiyat aralığı ve minimum harcama | C, ayrıca tüm etkinlik sayfalarındaki "from £X" satırı |
| Et helal mi | Helal aramaları için bölüm ya da sayfa |
| Çalışılan mekan ve kasaba adları | E |
| Geçmiş kurumsal müşteri adları | Kurumsal sayfa |
| Saatte kaç porsiyon çıkıyor | SSS ve düğün rehberi |
