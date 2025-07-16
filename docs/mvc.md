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

> Bu yapı sayesinde kodlar katmanlara ayrılarak daha anlaşılır, test edilebilir ve geliştirilebilir hale gelir.


