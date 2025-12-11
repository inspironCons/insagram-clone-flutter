# 📚 Dokumentasi Proyek: Instagram Clone

## 1. Ikhtisar Proyek
Aplikasi ini adalah kloning sederhana dari Instagram yang dibangun menggunakan **Flutter** dan **Supabase**. Kami mengutamakan struktur kode yang bersih dan terukur (**Clean Architecture**) untuk mendukung kolaborasi tim yang efisien.

### Fitur Utama
* **Otentikasi**: Login dan Registrasi pengguna baru.
* **Feed**: Menampilkan daftar postingan dari pengguna yang diikuti/semua pengguna.
* **Create Post**: Pengguna dapat mengunggah postingan baru (gambar + caption).
* **Profil**: Menampilkan informasi pengguna dan riwayat postingan.

***

## 2. Arsitektur & Teknologi

### 💻 Tech Stack
| Komponen | Teknologi | Keterangan |
| :--- | :--- | :--- |
| **Framework** | Flutter (Dart) | Antarmuka Pengguna |
| **Backend** | Supabase | Database, Otentikasi, Storage |
| **State Mgt.** | Riverpod | Manajemen State, Dependency Injection yang aman. |

### 🎯 Pola Arsitektur: Clean Architecture
Kami menggunakan **Clean Architecture** untuk memisahkan kode menjadi lapisan-lapisan yang ketat: **Presentation**, **Domain**, dan **Data**. Tujuannya adalah memastikan logika bisnis inti (*Domain*) independen dari detail implementasi.

| Layer | Fokus Utama | Fungsi Kunci |
| :--- | :--- | :--- |
| **Presentation** | UI & State Management | Menampilkan data dan mengelola *Providers* (State Notifier). |
| **Domain** | Logika Bisnis Inti | Berisi **Entities**, **Use Cases**, dan **Repository Contracts (Interfaces)**. |
| **Data** | Implementasi Eksternal | Implementasi **Repository** dan koneksi langsung ke **Supabase** (Data Source). |

### 🌊 State Management: Riverpod
**Riverpod** dipilih karena menawarkan *compile-time safety*, *testability* yang lebih baik, dan memfasilitasi injeksi `Use Cases` ke dalam *Presenter* (State Notifier), yang sangat ideal untuk Clean Architecture.

***

## 3. Struktur Folder (Feature-Driven)

Struktur dibagi berdasarkan fitur (`auth`, `feed`, `profile`) yang masing-masing memiliki tiga lapisan (Domain, Data, Presentation).

```agsl
lib/ 
├── features/ # Fokus Utama Tim (Organisasi Per Fitur) │ 
├── auth/ 
│ │ ├── data/ # Repositories & DataSources (Supabase Auth) 
│ │ ├── domain/ # Entities, Repository Contracts, UseCases 
│ │ └── presentation/ # Providers (State Notifiers), Screens, Widgets 
│ ├── feed/ # Struktur yang sama (Posts, Feeds) 
│ └── profile/ # Struktur yang sama (User Info, Post History) 
│ ├── core/ # Utilitas Global 
│ ├── constants/ # Styles, API keys (via .env), Colors 
│ ├── services/ # Supabase client singleton, Logging 
│ └── utils/ # Helper functions, Extensions 
│ └── main.dart # Entry point, ProviderScope
```

***

## 4. Panduan Implementasi Layer (Contoh Fitur Auth)

### A. Domain Layer (`lib/features/auth/domain/`)
**Tanggung Jawab**: Mendefinisikan **apa** yang dapat dilakukan sistem dan **apa** struktur datanya.

1.  **Entities**: Data model murni.
    ```dart
    // domain/entities/user_entity.dart
    class UserEntity {
        final String uid;
        final String email;
        // ...
    }
    ```
2.  **Repository Contracts**: *Interface* abstrak yang menjembatani Domain dan Data.
    ```dart
    // domain/repositories/auth_repository.dart
    abstract class AuthRepository {
        Future<UserEntity> login(String email, String password);
        Future<void> register(String email, String password);
        Stream<UserEntity?> getCurrentUser();
    }
    ```
3.  **Use Cases**: Kelas yang berisi *single business rule* (mengkoordinasikan Entity dan Repository).
    ```dart
    // domain/usecases/login_user_usecase.dart
    class LoginUserUseCase {
        final AuthRepository repository;
        // ...
        Future<UserEntity> call(String email, String password) async {
            // Logika bisnis (misal: validasi dasar)
            return await repository.login(email, password);
        }
    }
    ```

### B. Data Layer (`lib/features/auth/data/`)
**Tanggung Jawab**: Mengimplementasikan kontrak Domain, berinteraksi dengan Supabase.

1.  **Data Sources**: Kode untuk memanggil API Supabase.
2.  **Repository Implementation**: Mengimplementasikan `AuthRepository` dari Domain, mengubah data mentah dari Supabase menjadi `UserEntity`.

### C. Presentation Layer (`lib/features/auth/presentation/`)
**Tanggung Jawab**: Menampilkan UI, mengelola state, dan merespons interaksi pengguna.

1.  **Providers (State Notifier)**: Menggantikan ViewModel, memanggil `Use Cases`.
    ```dart
    // presentation/providers/login_notifier.dart
    class LoginNotifier extends StateNotifier<AsyncValue<UserEntity>> {
        final LoginUserUseCase loginUseCase;
        
        LoginNotifier(this.loginUseCase) : super(const AsyncValue.data(null));

        Future<void> signIn(String email, String password) async {
            state = const AsyncValue.loading();
            try {
                final user = await loginUseCase(email, password);
                state = AsyncValue.data(user);
            } catch (e, st) {
                state = AsyncValue.error(e, st);
            }
        }
    }
    // Provider untuk injeksi:
    final loginNotifierProvider = StateNotifierProvider<LoginNotifier, AsyncValue<UserEntity>>((ref) {
        // Injeksi UseCase yang dibutuhkan
        return LoginNotifier(ref.read(loginUserUseCaseProvider)); 
    });
    ```
2.  **Screens & Widgets**: *View* yang hanya berisi kode UI. Menggunakan `ref.watch()` dan `ref.read()` untuk berinteraksi dengan **Providers**.

***

## 5. Strategi Implementasi & Best Practices

### A. Simulasi Custom Backend (REST API)
Sesuai arahan proyek, kita **tidak akan bergantung penuh pada Supabase SDK** untuk pengambilan data. Kita akan memperlakukan Supabase sebagai **REST API standard**.
*   **Pendekatan**: Menggunakan HTTP Client (seperti `Dio` atau `http`) untuk menembak endpoint REST Supabase (`/rest/v1/...`).
*   **Tujuan**: Melatih struktur kode yang siap migrasi ke Custom Backend (Go/Node.js/Python) di masa depan.
*   **Konsekuensi**: Kita harus menangani *Network Exception*, *HTTP Headers (Authorization)*, dan *JSON Parsing* secara eksplisit di Data Layer.

### B. Riverpod 2.0 (AsyncNotifier)
Disarankan menggunakan **`AsyncNotifier`** (Class-based providers) daripada `StateNotifier`. Ini memberikan kontrol lebih baik untuk operasi asinkron (API calls), penanganan *loading/error state* otomatis, dan fitur *refresh*.

### C. Mapping Data: Model vs Entity
Pemisahan tegas sangat krusial karena kita mensimulasikan API luar:
*   **Entity** (`domain/entities`): Objek bisnis murni.
*   **Model** (`data/models`): Struktur data yang mengikuti respon JSON dari API (`extends Entity`).
*   **Mapper**: Logika konversi di Repository untuk mengubah `Model` menjadi `Entity`.

### D. Keamanan Data (RLS)
Meskipun akses via REST API, keamanan tetap diatur di sisi database menggunakan **Supabase Row Level Security (RLS)**.

***

## 6. Keamanan Konfigurasi

Informasi sensitif (URL Supabase, Anon Key) harus diisolasi dari kode sumber utama:

* **File**: `.env` (berisi key sensitif).
* **Library**: `flutter_dotenv` untuk memuat variabel.
* **Keamanan**: Pastikan file `.env` ditambahkan ke **`.gitignore`** dan tidak pernah di-*commit* ke Git.