# Model-View-Controller (MVC) Tasarımı

> MVC, web uygulamalarında **katmanlı mimari** sağlayarak kodun okunabilir, test edilebilir ve sürdürülebilir olmasını amaçlayan bir yazılım tasarım desenidir.

---

## 🛣️ Rotalar (Routes)

URL'ler için eşleştirici desenlerdir.

Örnek: GET /about HTTP/1.1



Tarayıcı `/about` adresini isteyince, framework bu isteği uygun kontrolcüye yönlendirir:

> “Görünen o ki `/about` sayfasını istedin, bunu `AboutController` sınıfına yönlendiriyorum.”

**Açıklama:**
- Rails gibi MVC frameworklerde her URL bir **controller#action** metoduna yönlendirilir.
- `config/routes.rb` dosyasında tanımlanır.
  
---

## 🗃️ Modeller (Models)

Veritabanı ile uygulama arasında köprü görevi görür.

Örnek Model: `User`

**Görevleri:**
- Veritabanı kayıtlarını sorgulamak (`User.find(1)`)
- Tekil kayıtları temsil etmek (bir kullanıcı nesnesi gibi)
- Validasyonları ve ilişkileri yönetmek

**Açıklama:**
- ActiveRecord gibi ORM yapıları üzerinden çalışır.
- Rails’te her model genellikle bir veritabanı tablosunu temsil eder.

---

## 🖼️ Görünümler (Views)

İstemciye (tarayıcıya) döndürülecek **cevap içeriğini** oluşturur.

**Formatlar:**
- HTML
- CSV
- PDF
- XML

**Açıklama:**
- Kullanıcıya gösterilecek sayfanın içeriğini üretir.
- Rails’te `.html.erb` ya da `.html.slim` gibi şablon dosyalarıdır.
- View'lar içinde genellikle sadece sunum mantığı olur (HTML+Ruby karışımı).

---

## 🧠 Kontrolcüler (Controllers)

Gelen isteği nasıl işleyeceğimizi belirler ve yanıtı tanımlar.

**Görevleri:**
- Kullanıcıdan gelen isteği alır (params, session vs.)
- İlgili modeli çağırır ve işleme sokar
- Hangi view dosyasının gösterileceğine karar verir

**Açıklama:**
- Rails’te `app/controllers` klasöründe yer alır.
- Örnek: `UsersController`, `PostsController` gibi.
- Her controller içinde `def show`, `def index`, `def create` gibi action (aksiyon) metotları yer alır.

---

## Özet (MVC Yapısı Nasıl İşler?)

Tarayıcı -> Route -> Controller -> Model -> View -> Tarayıcıya yanıt


- `Route`: URL’yi tanımlar, kontrolcüye yönlendirir.
- `Controller`: Mantığı yürütür, veri alır/gönderir.
- `Model`: Veritabanı işlemleriyle ilgilenir.
- `View`: Kullanıcıya gösterilecek çıktıyı oluşturur.

---
## Jeneratörler (Generators)
*Rails’in, tekrar eden dosya oluşturma işlerini bizim için otomatik olarak yapan komut satırı sihirbazlarıdır.
 Örnek: rails generate model User name:string
  Amacı:
  -Model, Controller, Migration gibi standart dosyaları doğru klasörlere, doğru içerikle hızlıca oluşturur.
  -Elle dosya yaratma ve temel kodları yazma zahmetinden kurtarır.
  -scaffold en güçlü jeneratorüdür; bir model için MVC+R katmanlarının tamamını oluşturur.

## Veritabanı Göçleri (Database Migrations)
*Veritabanı şemasının (tablolar, kolonlar) versiyon kontrol sistemidir.
 Örnek: 20231027103000_create_users.rb dosyası
  Mantığı:
   -Veritabanında yapılacak değişiklikleri (tablo ekle, kolon sil vb.) Ruby kodu olarak tanımlar. 
   -Bu sayede veritabanı yapısı, proje kodlarıyla birlikte yönetilebilir ve takım arkadaşlarıyla kolayca paylaşılabilir.
   -rails db:migrate komutu, henüz çalıştırılmamış "göç" dosyalarını çalıştırarak veritabanını günceller.

## Doğrulamalar (Validations)
*Veritabanına sadece istediğimiz kurallara uyan, "temiz" verilerin kaydedilmesini sağlayan koruma kalkanıdır.
  Örnek: validates :name, presence: true
   Yeri:
    Bu kurallar daima Model katmanında yaşar. Çünkü bir verinin ne olması gerektiği, o verinin kendi tanımıyla ilgilidir.
   Mantığı:
    -Bir kayıt .save metodu ile veritabanına gönderilmeden önce, bu kurallara uyup uymadığı kontrol edilir.
    -Kurala uymazsa, kayıt işlemi iptal edilir ve nesnenin .errors koleksiyonuna hata mesajları eklenir.
    -Felsefesi: "Fat Model, Skinny Controller". İş mantığı Model'de, akış kontrolü Controller'da kalır.


## İlişkiler (Associations)
Modeller (veritabanı tabloları) arasındaki mantıksal bağlantıları tanımlar.
Örnekler:
has_many :posts (Bir kullanıcının birden çok gönderisi vardır)
belongs_to :user (Bir gönderi bir kullanıcıya aittir)
has_one :profile (Bir kullanıcının bir tane profili vardır)
Amacı:
user.posts gibi kolay ve okunaklı komutlarla ilişkili verilere ulaşmamızı sağlar.
Veritabanındaki foreign_key (yabancı anahtar) ilişkilerini Ruby kodu seviyesinde anlamlı hale getirir.


## Kütüphaneler (Gems)
Başkaları tarafından yazılmış, paketlenmiş ve projemize kolayca ekleyebileceğimiz hazır kod bloklarıdır.
Örnek: gem 'devise' (Hazır üyelik sistemi)
Süreç:
Gemfile: Projenin ihtiyaç duyduğu tüm gem'lerin listelendiği dosyadır.
bundle install: Bu komut, Gemfile'daki listeye bakarak eksik gem'leri indirir ve kurar.
Mantığı: "Tekerleği yeniden icat etme." Güvenlik, dosya yükleme gibi yaygın ve karmaşık problemler için topluluk tarafından test edilmiş, güvenilir çözümleri kullanmamızı sağlar.


## Flash Mesajları (Flash Messages)
Bir işlemden sonra kullanıcıyı bilgilendirmek için sadece bir sonraki sayfada görünen geçici mesajlardır.
Örnek: redirect_to posts_path, notice: "Gönderi başarıyla oluşturuldu."
Nasıl Çalışır?:
Controller bir yönlendirme (redirect_to) yaptığında mesajı "flash belleğine" koyar.
Yönlendirilen yeni sayfa (View) bu mesajı okur ve gösterir.
Sayfa gösterildikten sonra mesaj bellekten otomatik olarak silinir. Sayfa yenilendiğinde tekrar görünmez.


## Güçlü Parametreler (Strong Parameters)
Formdan gelen verilerin hangilerinin veritabanına kaydedilmesine izin verildiğini belirten bir güvenlik filtresidir.
Örnek: params.require(:post).permit(:title, :content)
Amacı:
Kötü niyetli bir kullanıcının, formda olmayan alanları (örn: admin: true) göndererek sistemi manipüle etmesini önler.
Sadece "beyaz listedeki" (permit ile izin verilen) alanların güncellenmesini veya oluşturulmasını sağlar. Bu, Mass Assignment zafiyetini engeller.


# Part 27: Twitter Accounts Page Part 28: Setting Records with Before Actions  Part 29: Tweets Index & New Actions Part 30: Tweet Validations
# Part 31: Tweet Partial Part 32: Edit and Destroy Tweets Part 33: Twitter API  Part 34: Background Job for Posting Tweets  Part 35: Editing Tweets
#   Part 36: Background Jobs with Sidekiq Part 37: Creating a GitHub Repo to store our code  Part 38: Deploying to Heroku  Part 39: Dependent Destroy Model Associations
# Part 40: OmniAuth CSRF Protection Part 41: Next Steps  HTTP Server in Ruby from Scratch HTTP Server from Scratch: Rack & Rails Support




   