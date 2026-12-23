# AjansPilot · Hesap sistemini açma (Supabase)

Bu adımlar yapılana kadar AjansPilot eskisi gibi giriş ekranı olmadan, verileri tarayıcıda tutarak çalışır.

## 1. Supabase projesi aç
1. https://supabase.com adresinde ücretsiz hesap aç ve **New project** ile bir proje oluştur.
   Bölge olarak Avrupa'yı seç (ör. Frankfurt). Veritabanı şifresini güvenli bir yere kaydet.

## 2. Veritabanını kur
1. Supabase panelinde **SQL Editor → New query**'yi aç.
2. `supabase-kurulum.sql` dosyasının tamamını yapıştır ve **Run**'a bas.
   Bu adım, her kullanıcının yalnızca kendi verisini görebildiği tabloyu kurar.

## 3. Giriş ayarları
1. **Authentication → URL Configuration** sayfasına git.
   - **Site URL** alanına Netlify adresini yaz (ör. `https://ajanspilot.netlify.app`).
   - **Redirect URLs** listesine aynı adresi ekle.
   Doğrulama ve şifre sıfırlama e-postalarındaki bağlantılar bu adrese döner.
2. **Authentication → Sign In / Providers → Email** ayarında **Confirm email** açık kalsın (önerilir).
3. İstersen **Authentication → Emails** bölümünden e-posta metinlerini Türkçeleştir.
   Not: Supabase'in hazır e-posta servisi saatte çok az e-posta gönderir. Gerçek kullanıcı sayısı artınca
   **Authentication → Emails → SMTP Settings** bölümünden kendi e-posta servisini (ör. Resend, Brevo) bağla.

## 4. Anahtarları index.html'e yaz
1. **Project Settings → API (Data API)** sayfasından:
   - **Project URL**'yi kopyala.
   - **anon public** anahtarını kopyala (yeni panelde "Publishable key" diye de geçebilir).
2. `index.html` içinde şu iki satırı doldur:
   ```js
   const SUPABASE_URL='https://xxxx.supabase.co';
   const SUPABASE_ANON_KEY='eyJ...';
   ```
   Bu iki değer tarayıcıda görünmek üzere tasarlanmıştır; veriler SQL'deki kurallarla korunur.
   **service_role / secret anahtarını asla buraya yazma.**

## 5. Yayınla
Güncel `index.html`'i Netlify'a yükle. Artık site açılışta giriş ekranı gösterir.

## Bilmen gerekenler
- Bu tarayıcıda daha önce kayıtlı veri varsa, hesabın ilk girişinde "hesabına aktarılsın mı?" diye sorulur.
- Aynı hesap iki cihazda aynı anda düzenlenirse, en son kaydedilen hâl geçerli olur.
- Kullanıcı silme işlemi şimdilik Supabase panelinden (**Authentication → Users**) yapılır.
