# Kitap Oku Uygulaması

Bu uygulama, Android, iOS, macOS ve Windows platformlarında çalışan, EPUB formatındaki kitapları okumanıza ve okuma ilerlemenizi kendi Supabase hesabınız üzerinden senkronize etmenize olanak tanıyan bir Flutter uygulamasıdır.

## Özellikler
- **Çoklu Platform Desteği:** Android, iOS, macOS, Windows.
- **Kendi Veritabanınız:** Her kullanıcı kendi Supabase URL ve Anon Key bilgilerini girerek uygulamayı kullanır.
- **Otomatik Senkronizasyon:** Okuma ilerlemeniz otomatik olarak buluta kaydedilir ve diğer cihazlarınızda senkronize edilir.
- **Çevrimdışı Okuma:** Kitaplar cihazınıza kaydedilir, internet olmasa da okumaya devam edebilirsiniz.

## Kurulum ve Kullanım

1. **Supabase Hesabı Oluşturun:**
   - [supabase.com](https://supabase.com) adresine gidin ve bir proje oluşturun.
   - Projenizdeki "Settings -> API" bölümünden `URL` ve `Anon Key` bilgilerini alın.

2. **Veritabanı Şemasını Hazırlayın:**
   - Proje ana dizinindeki `supabase_schema.sql` dosyasının içeriğini kopyalayın.
   - Supabase Dashboard -> SQL Editor kısmına yapıştırın ve `Run` butonuna basın.

3. **Uygulamayı Çalıştırın:**
   - Flutter yüklü olduğundan emin olun.
   - `flutter run` komutu ile uygulamayı başlatın.
   - Uygulama ayarlarından Supabase bilgilerinizi girin ve kaydedin.
   - Giriş yapın veya kayıt olun.

4. **Kitap Ekleyin:**
   - Sağ alttaki `+` butonuna basarak cihazınızdaki bir `.epub` dosyasını seçin.
   - Kitabı açın ve okumaya başlayın.

## Teknik Detaylar
- **Frontend:** Flutter
- **Backend:** Supabase (Auth, DB)
- **Kitap Okuyucu:** epub_view
- **Yerel Depolama:** shared_preferences, path_provider
