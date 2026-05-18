# 👟 Kicks App - E-Ticaret Katalog Simülasyonu


## 📌 Projenin Amacı ve Kısa Açıklama
Kicks App, Flutter kullanılarak geliştirilmiş, modern UI/UX prensiplerine ve yazılım mimarisi standartlarına uygun dinamik bir mobil katalog uygulamasıdır. 

Proje kapsamında harici bir paket kullanılmadan, yalnızca çekirdek `material.dart` kütüphanesi ile **MVC / Clean Architecture** taslağına uygun bir proje klasörlemesi (Models, Views, Services) yapılmıştır. Mock JSON verileri `fromJson` metodu ile nesne yönelimli modellere dönüştürülmüş ve temel seviye State Management (Sepet yönetimi) başarıyla simüle edilmiştir.

## ✨ Öne Çıkan Özellikler ve Kazanımlar
* **Dinamik Veri İşleme:** Simüle edilmiş JSON verilerinin Dart modellerine dönüştürülmesi.
* **Arama ve Filtreleme:** Ürün adı ve markaya göre anlık (real-time) liste filtreleme algoritması.
* **Gelişmiş Navigasyon:** `Navigator.push` mekanizması ile sayfalar arası (Detay ve Sepet ekranlarına) güvenli model/veri taşıma.
* **Sepet Simülasyonu:** Eklentisiz lokal state yönetimi ile sepete ürün ekleme, anlık sayaç güncelleme ve toplam tutar hesaplama.
* **Özel Arayüz Tasarımı:** GridView, ListView ve transparan AppBar yapıları ile esnek, karanlık tema (Dark Mode) odaklı tasarım.

## 🛠 Kullanılan Teknolojiler ve Sürüm Bilgisi
* **Framework:** Flutter SDK (Sürüm 3.41.9)
* **Dil:** Dart SDK
* **Geliştirme Ortamı:** Visual Studio Code & Android Emulator

## 🚀 Çalıştırma Adımları

Projeyi kendi lokal ortamınızda derleyip test etmek için aşağıdaki adımları sırasıyla terminalinize giriniz:

1. Projeyi Klonlayın
```bash
git clone [https://github.com/mertkopuz/kicks_app.git](https://github.com/mertkopuz/kicks_app.git)

2. Proje Klasörüne Geçiş Yapın

Bash
cd kicks_app
3. Çekirdek Paketleri Yükleyin

Bash
flutter pub get
4. Uygulamayı Derleyin ve Çalıştırın

Bash
flutter run
(Not: Derleme işleminden önce sisteminizde aktif bir Android/iOS emülatörünün veya USB Hata Ayıklama modu açık fiziksel bir cihazın bağlı olduğundan emin olunuz.)