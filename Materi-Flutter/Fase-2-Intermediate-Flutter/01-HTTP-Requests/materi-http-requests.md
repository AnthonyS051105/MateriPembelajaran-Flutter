# HTTP Requests (http & dio)

## 📚 Pengenalan HTTP Requests di Flutter

### Apa itu HTTP Request?

**HTTP Request** adalah cara aplikasi kita berkomunikasi dengan server melalui internet menggunakan protokol HTTP (HyperText Transfer Protocol). Dalam Flutter, kita mengirim request ke server (biasanya berupa REST API) untuk:

- **Mengambil data** (GET) - contoh: daftar produk, berita, cuaca
- **Mengirim data** (POST) - contoh: registrasi user, login, upload foto
- **Memperbarui data** (PUT/PATCH) - contoh: edit profil, update status
- **Menghapus data** (DELETE) - contoh: hapus postingan, remove item

### Permisalan Sederhana

Bayangkan kamu pesan makanan lewat aplikasi:

1. **Request GET**: Kamu buka aplikasi, aplikasi minta daftar restoran ke server → server kirim balik data restoran
2. **Request POST**: Kamu pesan nasi goreng, aplikasi kirim pesanan ke server → server proses dan kirim konfirmasi
3. **Request PUT**: Kamu ubah alamat pengiriman → server update data alamatmu
4. **Request DELETE**: Kamu batalkan pesanan → server hapus pesanan dari database

Nah, di Flutter, kita butuh package/library untuk melakukan komunikasi HTTP ini.

---

## 🔧 Package HTTP di Flutter

Ada 2 package populer untuk HTTP Request di Flutter:

### 1. **Package `http`** (Official dari Dart Team)

- ✅ Simple, ringan, mudah dipelajari
- ✅ Cocok untuk request sederhana
- ❌ Fitur terbatas (tidak ada interceptor, timeout otomatis, dll)

### 2. **Package `dio`** (Community, Lebih Powerful)

- ✅ Fitur lengkap (interceptor, timeout, cancel request, upload progress)
- ✅ Error handling lebih baik
- ✅ Cocok untuk aplikasi production
- ❌ Sedikit lebih kompleks

**Rekomendasi**: Mulai dengan `http` untuk belajar konsep dasar, lalu upgrade ke `dio` untuk project serius.

---

## 📦 Instalasi Package

### Instalasi `http`

Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
```

Lalu jalankan:

```bash
flutter pub get
```

### Instalasi `dio`

Tambahkan di `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  dio: ^5.4.0
```

Lalu jalankan:

```bash
flutter pub get
```

---

## 🌐 HTTP Methods (Metode Request)

| Method     | Fungsi                         | Contoh Kasus                      |
| ---------- | ------------------------------ | --------------------------------- |
| **GET**    | Mengambil data dari server     | Ambil list produk, user profile   |
| **POST**   | Mengirim data baru ke server   | Registrasi, login, kirim komentar |
| **PUT**    | Update data (replace semua)    | Edit profil lengkap               |
| **PATCH**  | Update data (replace sebagian) | Update nama saja, atau email saja |
| **DELETE** | Hapus data dari server         | Hapus post, hapus user            |

---

## 📖 Konsep Penting yang Harus Dipahami

### 1. **API Endpoint**

URL lengkap yang kita tuju. Contoh:

```
https://jsonplaceholder.typicode.com/posts
```

- `https://` → Protokol (secure)
- `jsonplaceholder.typicode.com` → Domain/Host
- `/posts` → Path/Route

### 2. **Request Headers**

Informasi tambahan yang dikirim ke server, seperti:

- `Content-Type`: Tipe data yang dikirim (biasanya `application/json`)
- `Authorization`: Token untuk autentikasi (contoh: `Bearer token123`)
- `Accept`: Tipe data yang kita terima dari server

### 3. **Request Body**

Data yang dikirim ke server (biasanya format JSON) untuk method POST/PUT/PATCH.

Contoh:

```json
{
  "title": "Flutter HTTP",
  "body": "Belajar HTTP Request",
  "userId": 1
}
```

### 4. **Response (Respons dari Server)**

Balasan dari server yang berisi:

- **Status Code**: Angka yang menunjukkan hasil request
  - `200-299`: Success (berhasil)
  - `400-499`: Client Error (kesalahan dari kita)
  - `500-599`: Server Error (kesalahan dari server)
- **Response Body**: Data yang dikirim server (biasanya JSON)
- **Response Headers**: Informasi tambahan dari server

### 5. **Status Code Penting**

| Code | Arti                  | Keterangan                           |
| ---- | --------------------- | ------------------------------------ |
| 200  | OK                    | Request berhasil                     |
| 201  | Created               | Data berhasil dibuat (POST berhasil) |
| 400  | Bad Request           | Request tidak valid (data salah)     |
| 401  | Unauthorized          | Tidak punya akses (perlu login)      |
| 404  | Not Found             | Data/endpoint tidak ditemukan        |
| 500  | Internal Server Error | Error di server                      |

### 6. **Asynchronous Programming**

HTTP Request membutuhkan waktu (bisa lambat jika internet jelek), jadi kita menggunakan:

- **`async`**: Menandai function sebagai asynchronous
- **`await`**: Menunggu hasil dari operasi asynchronous
- **`Future`**: Tipe data yang merepresentasikan nilai di masa depan

Contoh:

```dart
Future<void> fetchData() async {
  var response = await http.get(Uri.parse('https://api.com/data'));
  // Kode ini baru dijalankan setelah response diterima
  print(response.body);
}
```

---

## 💻 Syntax Penting yang Harus Dikuasai

### A. Package `http`

#### 1. Import Package

```dart
import 'package:http/http.dart' as http;
import 'dart:convert'; // Untuk jsonDecode dan jsonEncode
```

#### 2. GET Request

```dart
// Basic GET
var response = await http.get(Uri.parse('https://api.com/data'));

// GET dengan headers
var response = await http.get(
  Uri.parse('https://api.com/data'),
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer token123'
  },
);

// Cek status code
if (response.statusCode == 200) {
  // Berhasil
  var data = jsonDecode(response.body);
  print(data);
} else {
  // Gagal
  print('Error: ${response.statusCode}');
}
```

#### 3. POST Request

```dart
var response = await http.post(
  Uri.parse('https://api.com/posts'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({
    'title': 'Flutter',
    'body': 'Belajar HTTP',
    'userId': 1,
  }),
);
```

#### 4. PUT Request

```dart
var response = await http.put(
  Uri.parse('https://api.com/posts/1'),
  headers: {'Content-Type': 'application/json'},
  body: jsonEncode({
    'id': 1,
    'title': 'Updated Title',
    'body': 'Updated Body',
    'userId': 1,
  }),
);
```

#### 5. DELETE Request

```dart
var response = await http.delete(
  Uri.parse('https://api.com/posts/1'),
  headers: {'Content-Type': 'application/json'},
);
```

---

### B. Package `dio`

#### 1. Import dan Inisialisasi

```dart
import 'package:dio/dio.dart';

// Buat instance Dio
final dio = Dio();

// Atau dengan konfigurasi
final dio = Dio(BaseOptions(
  baseUrl: 'https://api.com',
  connectTimeout: Duration(seconds: 5),
  receiveTimeout: Duration(seconds: 3),
  headers: {
    'Content-Type': 'application/json',
  },
));
```

#### 2. GET Request

```dart
try {
  var response = await dio.get('/posts');
  print(response.data); // Otomatis parse JSON
  print(response.statusCode);
} catch (e) {
  print('Error: $e');
}
```

#### 3. POST Request

```dart
try {
  var response = await dio.post(
    '/posts',
    data: {
      'title': 'Flutter',
      'body': 'Belajar Dio',
      'userId': 1,
    },
  );
  print(response.data);
} catch (e) {
  print('Error: $e');
}
```

#### 4. PUT & DELETE

```dart
// PUT
await dio.put('/posts/1', data: {'title': 'Updated'});

// DELETE
await dio.delete('/posts/1');
```

#### 5. Interceptor (Fitur Canggih Dio)

```dart
dio.interceptors.add(InterceptorsWrapper(
  onRequest: (options, handler) {
    // Dijalankan sebelum request dikirim
    print('Sending request to: ${options.path}');
    return handler.next(options);
  },
  onResponse: (response, handler) {
    // Dijalankan setelah response diterima
    print('Response received: ${response.statusCode}');
    return handler.next(response);
  },
  onError: (DioException e, handler) {
    // Dijalankan saat error
    print('Error: ${e.message}');
    return handler.next(e);
  },
));
```

#### 6. Cancel Request (Dio)

```dart
CancelToken cancelToken = CancelToken();

// Kirim request
dio.get('/posts', cancelToken: cancelToken);

// Cancel request
cancelToken.cancel('User cancelled');
```

#### 7. Upload File dengan Progress (Dio)

```dart
FormData formData = FormData.fromMap({
  'file': await MultipartFile.fromFile(
    '/path/to/file.jpg',
    filename: 'upload.jpg',
  ),
});

await dio.post(
  '/upload',
  data: formData,
  onSendProgress: (sent, total) {
    print('Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
  },
);
```

---

## 🎯 Error Handling yang Baik

### Dengan `http`

```dart
try {
  var response = await http.get(Uri.parse('https://api.com/data'));

  if (response.statusCode == 200) {
    var data = jsonDecode(response.body);
    return data;
  } else if (response.statusCode == 404) {
    throw Exception('Data not found');
  } else {
    throw Exception('Failed to load data: ${response.statusCode}');
  }
} catch (e) {
  print('Error: $e');
  rethrow; // Lempar error ke atas agar bisa ditangani UI
}
```

### Dengan `dio`

```dart
try {
  var response = await dio.get('/posts');
  return response.data;
} on DioException catch (e) {
  if (e.type == DioExceptionType.connectionTimeout) {
    throw Exception('Connection timeout');
  } else if (e.type == DioExceptionType.receiveTimeout) {
    throw Exception('Receive timeout');
  } else if (e.response?.statusCode == 404) {
    throw Exception('Data not found');
  } else {
    throw Exception('Error: ${e.message}');
  }
} catch (e) {
  throw Exception('Unexpected error: $e');
}
```

---

## 🔐 Best Practices

### 1. **Gunakan BaseURL**

Jangan hardcode full URL di setiap request.

❌ Bad:

```dart
await dio.get('https://api.example.com/posts');
await dio.get('https://api.example.com/users');
```

✅ Good:

```dart
final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
await dio.get('/posts');
await dio.get('/users');
```

### 2. **Gunakan Model Class**

Jangan akses JSON langsung dengan Map.

❌ Bad:

```dart
var data = response.data;
print(data['title']); // Rentan error
```

✅ Good:

```dart
class Post {
  final int id;
  final String title;

  Post.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'];
}

Post post = Post.fromJson(response.data);
print(post.title); // Type safe
```

### 3. **Pisahkan Logic ke Service Layer**

Jangan lakukan HTTP request langsung di widget.

✅ Good:

```dart
class PostService {
  final Dio dio;

  PostService(this.dio);

  Future<List<Post>> getPosts() async {
    try {
      var response = await dio.get('/posts');
      return (response.data as List)
          .map((json) => Post.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load posts: $e');
    }
  }
}
```

### 4. **Tambahkan Loading & Error State**

Beri feedback ke user saat loading atau error.

### 5. **Set Timeout**

Agar aplikasi tidak nunggu selamanya jika internet lambat.

```dart
final dio = Dio(BaseOptions(
  connectTimeout: Duration(seconds: 10),
  receiveTimeout: Duration(seconds: 5),
));
```

---

## 🧪 Testing API dengan Tools

Sebelum coding, test dulu API-nya pakai:

- **Postman**: https://www.postman.com/
- **Thunder Client** (VS Code Extension)
- **curl** (Command line)

Contoh test dengan curl:

```bash
# GET
curl https://jsonplaceholder.typicode.com/posts

# POST
curl -X POST https://jsonplaceholder.typicode.com/posts \
  -H "Content-Type: application/json" \
  -d '{"title":"Flutter","body":"Test","userId":1}'
```

---

## 📚 Free API untuk Latihan

| API             | URL                          | Deskripsi         |
| --------------- | ---------------------------- | ----------------- |
| JSONPlaceholder | jsonplaceholder.typicode.com | Fake REST API     |
| ReqRes          | reqres.in                    | Fake user data    |
| OpenWeatherMap  | openweathermap.org/api       | Weather data      |
| The Cat API     | thecatapi.com                | Random cat images |
| REST Countries  | restcountries.com            | Country info      |

---

## 🎓 Rangkuman

| Aspek           | `http`                 | `dio`                              |
| --------------- | ---------------------- | ---------------------------------- |
| Kompleksitas    | Simple                 | Advanced                           |
| Fitur           | Basic                  | Lengkap (interceptor, cancel, dll) |
| Error Handling  | Manual                 | Built-in (DioException)            |
| JSON Parsing    | Manual (jsonDecode)    | Otomatis                           |
| Timeout         | Tidak ada default      | Ada configurasi                    |
| Interceptor     | Tidak ada              | Ada                                |
| Upload Progress | Tidak ada              | Ada                                |
| Cocok untuk     | Belajar, project kecil | Production app                     |

**Kesimpulan**:

- Gunakan `http` untuk memahami konsep dasar HTTP Request
- Upgrade ke `dio` untuk aplikasi production dengan kebutuhan lebih kompleks

---

## 📌 Hal Penting yang Harus Diingat

1. ✅ Selalu gunakan `async`/`await` untuk HTTP request
2. ✅ Selalu tambahkan `try-catch` untuk error handling
3. ✅ Cek `statusCode` sebelum parse data
4. ✅ Gunakan `Uri.parse()` untuk URL (package `http`)
5. ✅ Set timeout agar aplikasi tidak hang
6. ✅ Jangan lakukan HTTP request di `build()` method widget
7. ✅ Gunakan `FutureBuilder` atau state management untuk handle loading state
8. ✅ Pisahkan API logic ke service layer (jangan campur dengan UI)

---

## 🚀 Langkah Selanjutnya

Setelah menguasai HTTP Requests:

1. **JSON Parsing**: Cara convert JSON ↔ Dart Object dengan efisien
2. **State Management**: Cara manage data yang didapat dari API (Provider/Riverpod)
3. **Error Handling**: Cara handle berbagai jenis error dengan baik
4. **Caching**: Cara simpan data di local agar tidak perlu fetch terus
5. **Pagination**: Cara load data bertahap (untuk list panjang)

---

**📖 Lihat file `contoh-http-requests.dart` untuk implementasi lengkap!**
