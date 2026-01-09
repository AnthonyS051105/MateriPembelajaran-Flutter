// ============================================================================
// CONTOH LENGKAP HTTP REQUESTS dengan PACKAGE HTTP & DIO
// ============================================================================
// File ini berisi implementasi lengkap HTTP Request menggunakan:
// 1. Package 'http' (Basic)
// 2. Package 'dio' (Advanced)
// 
// Setiap baris kode dijelaskan dengan detail untuk pemahaman mendalam
// ============================================================================

import 'dart:convert'; // Library untuk encode/decode JSON
import 'package:flutter/material.dart'; // Framework Flutter
import 'package:http/http.dart' as http; // Package HTTP (basic)
import 'package:dio/dio.dart'; // Package Dio (advanced)

// ============================================================================
// BAGIAN 1: MODEL CLASS (Data Structure)
// ============================================================================
// Model class digunakan untuk merepresentasikan struktur data dari API
// Ini membuat kode lebih type-safe dan mudah digunakan

/// Class Post merepresentasikan data dari API JSONPlaceholder
/// Setiap property sesuai dengan field yang ada di JSON response
class Post {
  final int userId; // ID user yang membuat post
  final int id; // ID unik dari post
  final String title; // Judul post
  final String body; // Isi/konten post

  // Constructor untuk membuat object Post
  // 'required' berarti parameter wajib diisi saat membuat object
  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  /// Factory constructor untuk membuat Post dari JSON
  /// Digunakan saat kita terima data dari API (parsing JSON ke Object)
  /// 
  /// Parameter json bertipe Map<String, dynamic> (struktur key-value)
  /// dynamic artinya value bisa berupa tipe data apapun (int, string, list, dll)
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      userId: json['userId'] as int, // Ambil userId dari JSON, cast ke int
      id: json['id'] as int, // Ambil id dari JSON, cast ke int
      title: json['title'] as String, // Ambil title dari JSON, cast ke String
      body: json['body'] as String, // Ambil body dari JSON, cast ke String
    );
  }

  /// Method untuk convert Post object ke JSON (Map)
  /// Digunakan saat kita mau kirim data ke API (Object ke JSON)
  /// 
  /// Return type Map<String, dynamic> sesuai format JSON
  Map<String, dynamic> toJson() {
    return {
      'userId': userId, // Key 'userId' dengan value dari property userId
      'id': id, // Key 'id' dengan value dari property id
      'title': title, // Key 'title' dengan value dari property title
      'body': body, // Key 'body' dengan value dari property body
    };
  }

  /// Override toString untuk print object dengan lebih readable
  /// Berguna untuk debugging
  @override
  String toString() {
    return 'Post{id: $id, userId: $userId, title: $title, body: $body}';
  }
}

// ============================================================================
// BAGIAN 2: SERVICE LAYER dengan PACKAGE HTTP (Basic)
// ============================================================================
// Service layer adalah tempat kita letakkan semua logic HTTP Request
// Memisahkan logic API dari UI agar kode lebih clean dan maintainable

/// PostServiceHttp menggunakan package 'http' (basic)
/// Class ini handle semua operasi CRUD (Create, Read, Update, Delete) untuk Post
class PostServiceHttp {
  // Base URL API yang akan kita gunakan
  // JSONPlaceholder adalah fake REST API untuk testing dan prototyping
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // ============================================================
  // GET REQUEST - Mengambil semua posts
  // ============================================================
  /// Fetch semua posts dari API
  /// Return type Future<List<Post>> artinya method ini async dan return list Post
  /// 
  /// Future = nilai yang akan ada di masa depan (karena perlu waktu fetch dari server)
  Future<List<Post>> getPosts() async {
    try {
      // URI.parse() convert string URL menjadi object Uri
      // '$baseUrl/posts' akan menjadi 'https://jsonplaceholder.typicode.com/posts'
      final uri = Uri.parse('$baseUrl/posts');

      // await = tunggu sampai request selesai baru lanjut ke line berikutnya
      // http.get() mengirim GET request ke URL yang diberikan
      // response berisi status code, headers, dan body dari server
      final response = await http.get(uri);

      // Cek apakah request berhasil dengan melihat status code
      // 200 = OK (request berhasil)
      if (response.statusCode == 200) {
        // jsonDecode() convert string JSON menjadi struktur data Dart (List/Map)
        // response.body adalah string JSON dari server
        // as List cast hasil decode menjadi List (karena API return array)
        final List<dynamic> jsonData = jsonDecode(response.body) as List;

        // Loop setiap item di jsonData dan convert ke Post object
        // map() transform setiap element, toList() convert Iterable ke List
        final List<Post> posts = jsonData
            .map((json) => Post.fromJson(json as Map<String, dynamic>))
            .toList();

        return posts; // Return list of Post objects
      } else {
        // Jika status code bukan 200, throw exception dengan pesan error
        // Exception akan ditangkap di catch block atau di UI
        throw Exception(
            'Failed to load posts. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // Catch semua error yang terjadi (network error, parsing error, dll)
      // rethrow lempar kembali error agar bisa ditangani di level atas (UI)
      print('Error in getPosts: $e'); // Print error untuk debugging
      rethrow; // Lempar ulang error
    }
  }

  // ============================================================
  // GET REQUEST - Mengambil satu post by ID
  // ============================================================
  /// Fetch satu post berdasarkan ID
  /// Parameter id untuk specify post mana yang mau diambil
  Future<Post> getPostById(int id) async {
    try {
      // Buat URL dengan ID yang spesifik: /posts/1, /posts/2, dll
      final uri = Uri.parse('$baseUrl/posts/$id');

      // Kirim GET request ke endpoint dengan ID tertentu
      final response = await http.get(uri);

      // Cek status code
      if (response.statusCode == 200) {
        // Decode JSON response menjadi Map
        final Map<String, dynamic> jsonData =
            jsonDecode(response.body) as Map<String, dynamic>;

        // Convert Map ke Post object menggunakan factory constructor
        final post = Post.fromJson(jsonData);

        return post; // Return single Post object
      } else if (response.statusCode == 404) {
        // 404 = Not Found, data dengan ID tersebut tidak ada
        throw Exception('Post with ID $id not found');
      } else {
        throw Exception(
            'Failed to load post. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getPostById: $e');
      rethrow;
    }
  }

  // ============================================================
  // POST REQUEST - Membuat post baru
  // ============================================================
  /// Create post baru di server
  /// Parameter post adalah object Post yang akan dikirim
  Future<Post> createPost(Post post) async {
    try {
      final uri = Uri.parse('$baseUrl/posts');

      // http.post() mengirim POST request
      // Butuh 3 parameter: url, headers, dan body
      final response = await http.post(
        uri,
        // headers memberitahu server tipe data yang kita kirim
        headers: {
          'Content-Type':
              'application/json', // Kita kirim data dalam format JSON
        },
        // body adalah data yang dikirim ke server
        // jsonEncode() convert Dart object (Map) ke string JSON
        // post.toJson() convert Post object ke Map dulu
        body: jsonEncode(post.toJson()),
      );

      // 201 = Created, data berhasil dibuat di server
      if (response.statusCode == 201) {
        // Parse response body untuk dapatkan data post yang baru dibuat
        // Biasanya server return data lengkap dengan ID yang di-generate
        final Map<String, dynamic> jsonData =
            jsonDecode(response.body) as Map<String, dynamic>;

        final createdPost = Post.fromJson(jsonData);
        return createdPost;
      } else {
        throw Exception(
            'Failed to create post. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in createPost: $e');
      rethrow;
    }
  }

  // ============================================================
  // PUT REQUEST - Update post (replace semua data)
  // ============================================================
  /// Update post yang sudah ada (replace seluruh data)
  /// Parameter id untuk specify post mana yang mau diupdate
  /// Parameter post adalah data baru yang akan menggantikan data lama
  Future<Post> updatePost(int id, Post post) async {
    try {
      final uri = Uri.parse('$baseUrl/posts/$id');

      // http.put() mengirim PUT request untuk update data
      final response = await http.put(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(post.toJson()),
      );

      // 200 = OK, update berhasil
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData =
            jsonDecode(response.body) as Map<String, dynamic>;

        final updatedPost = Post.fromJson(jsonData);
        return updatedPost;
      } else {
        throw Exception(
            'Failed to update post. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in updatePost: $e');
      rethrow;
    }
  }

  // ============================================================
  // PATCH REQUEST - Update post (update sebagian data saja)
  // ============================================================
  /// Update sebagian data post (misalnya title saja)
  /// Parameter partialData adalah Map yang berisi field yang mau diupdate
  Future<Post> patchPost(int id, Map<String, dynamic> partialData) async {
    try {
      final uri = Uri.parse('$baseUrl/posts/$id');

      // http.patch() untuk update partial (tidak semua field)
      final response = await http.patch(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(partialData), // Kirim hanya field yang diupdate
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData =
            jsonDecode(response.body) as Map<String, dynamic>;

        final patchedPost = Post.fromJson(jsonData);
        return patchedPost;
      } else {
        throw Exception(
            'Failed to patch post. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in patchPost: $e');
      rethrow;
    }
  }

  // ============================================================
  // DELETE REQUEST - Hapus post
  // ============================================================
  /// Delete post dari server
  /// Return bool untuk indicate apakah delete berhasil
  Future<bool> deletePost(int id) async {
    try {
      final uri = Uri.parse('$baseUrl/posts/$id');

      // http.delete() mengirim DELETE request
      final response = await http.delete(uri);

      // 200 atau 204 (No Content) = delete berhasil
      if (response.statusCode == 200 || response.statusCode == 204) {
        return true; // Delete berhasil
      } else {
        throw Exception(
            'Failed to delete post. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in deletePost: $e');
      return false; // Delete gagal
    }
  }
}

// ============================================================================
// BAGIAN 3: SERVICE LAYER dengan PACKAGE DIO (Advanced)
// ============================================================================
// Dio adalah HTTP client yang lebih powerful dengan fitur lebih lengkap
// Cocok untuk aplikasi production yang butuh interceptor, cancel request, dll

/// PostServiceDio menggunakan package 'dio' (advanced)
/// Fitur tambahan: interceptor, timeout, cancel request, error handling lebih baik
class PostServiceDio {
  // Instance Dio yang akan digunakan untuk semua request
  // late berarti variable ini akan diinisialisasi sebelum digunakan
  late final Dio _dio;

  // Base URL API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Constructor untuk inisialisasi Dio dengan konfigurasi
  PostServiceDio() {
    // Buat instance Dio dengan BaseOptions (konfigurasi default)
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl, // Set base URL agar tidak perlu tulis full URL di setiap request
      connectTimeout: const Duration(seconds: 10), // Timeout untuk koneksi ke server (10 detik)
      receiveTimeout: const Duration(seconds: 8), // Timeout untuk terima response (8 detik)
      headers: {
        'Content-Type': 'application/json', // Default header untuk semua request
        'Accept': 'application/json', // Kita terima response dalam format JSON
      },
    ));

    // Tambahkan interceptor untuk log dan custom logic
    _addInterceptors();
  }

  // ============================================================
  // Setup Interceptors
  // ============================================================
  /// Interceptors adalah "middleware" yang berjalan sebelum/sesudah request
  /// Berguna untuk logging, modifikasi request/response, handle error global
  void _addInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        // onRequest dipanggil sebelum request dikirim ke server
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          // Log informasi request untuk debugging
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
          print('🚀 REQUEST [${options.method}] => ${options.path}');
          print('Headers: ${options.headers}');
          print('Data: ${options.data}');
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

          // handler.next() lanjutkan request (wajib dipanggil)
          return handler.next(options);
        },

        // onResponse dipanggil setelah response diterima dari server
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          // Log informasi response
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
          print(
              '✅ RESPONSE [${response.statusCode}] => ${response.requestOptions.path}');
          print('Data: ${response.data}');
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

          // handler.next() lanjutkan dengan response (wajib dipanggil)
          return handler.next(response);
        },

        // onError dipanggil ketika terjadi error (network error, timeout, dll)
        onError: (DioException error, ErrorInterceptorHandler handler) {
          // Log informasi error
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
          print('❌ ERROR [${error.response?.statusCode}] => ${error.requestOptions.path}');
          print('Error Type: ${error.type}');
          print('Message: ${error.message}');
          print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

          // handler.next() lanjutkan dengan error (wajib dipanggil)
          return handler.next(error);
        },
      ),
    );
  }

  // ============================================================
  // GET REQUEST - Mengambil semua posts
  // ============================================================
  /// Fetch semua posts menggunakan Dio
  Future<List<Post>> getPosts() async {
    try {
      // Dio lebih simple: tidak perlu Uri.parse, langsung string path
      // Path '/posts' akan otomatis digabung dengan baseUrl
      final response = await _dio.get('/posts');

      // response.data sudah otomatis di-decode jadi List/Map
      // Tidak perlu jsonDecode() seperti di package http
      final List<dynamic> jsonData = response.data as List;

      // Convert List<dynamic> ke List<Post>
      final List<Post> posts =
          jsonData.map((json) => Post.fromJson(json)).toList();

      return posts;
    } on DioException catch (e) {
      // DioException adalah custom exception dari Dio
      // Lebih detail dan memudahkan error handling
      _handleDioError(e); // Helper method untuk handle error
      rethrow;
    } catch (e) {
      print('Unexpected error in getPosts: $e');
      rethrow;
    }
  }

  // ============================================================
  // GET REQUEST - Mengambil satu post by ID
  // ============================================================
  Future<Post> getPostById(int id) async {
    try {
      // GET request ke /posts/1, /posts/2, dll
      final response = await _dio.get('/posts/$id');

      // response.data otomatis decoded jadi Map
      final post = Post.fromJson(response.data);
      return post;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in getPostById: $e');
      rethrow;
    }
  }

  // ============================================================
  // POST REQUEST - Membuat post baru
  // ============================================================
  Future<Post> createPost(Post post) async {
    try {
      // POST request dengan data
      // Dio otomatis encode Map ke JSON, tidak perlu jsonEncode()
      final response = await _dio.post(
        '/posts',
        data: post.toJson(), // Langsung kirim Map, Dio auto handle
      );

      // Parse response
      final createdPost = Post.fromJson(response.data);
      return createdPost;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in createPost: $e');
      rethrow;
    }
  }

  // ============================================================
  // PUT REQUEST - Update post
  // ============================================================
  Future<Post> updatePost(int id, Post post) async {
    try {
      // PUT request untuk update seluruh data
      final response = await _dio.put(
        '/posts/$id',
        data: post.toJson(),
      );

      final updatedPost = Post.fromJson(response.data);
      return updatedPost;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in updatePost: $e');
      rethrow;
    }
  }

  // ============================================================
  // PATCH REQUEST - Update post (partial)
  // ============================================================
  Future<Post> patchPost(int id, Map<String, dynamic> partialData) async {
    try {
      // PATCH request untuk update sebagian data
      final response = await _dio.patch(
        '/posts/$id',
        data: partialData,
      );

      final patchedPost = Post.fromJson(response.data);
      return patchedPost;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in patchPost: $e');
      rethrow;
    }
  }

  // ============================================================
  // DELETE REQUEST - Hapus post
  // ============================================================
  Future<bool> deletePost(int id) async {
    try {
      // DELETE request
      final response = await _dio.delete('/posts/$id');

      // Cek status code untuk pastikan delete berhasil
      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException catch (e) {
      _handleDioError(e);
      return false;
    } catch (e) {
      print('Unexpected error in deletePost: $e');
      return false;
    }
  }

  // ============================================================
  // ADVANCED: Cancel Request
  // ============================================================
  /// Contoh cara cancel request (berguna untuk search yang cepat berubah)
  Future<List<Post>> getPostsWithCancel(CancelToken cancelToken) async {
    try {
      // Kirim request dengan cancelToken
      // Jika cancelToken.cancel() dipanggil, request akan dibatalkan
      final response = await _dio.get(
        '/posts',
        cancelToken: cancelToken, // Pass cancelToken
      );

      final List<Post> posts = (response.data as List)
          .map((json) => Post.fromJson(json))
          .toList();

      return posts;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        print('Request was cancelled');
      }
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in getPostsWithCancel: $e');
      rethrow;
    }
  }

  // ============================================================
  // ADVANCED: Query Parameters
  // ============================================================
  /// Contoh GET request dengan query parameters
  /// URL jadi: /posts?userId=1&_limit=5
  Future<List<Post>> getPostsByUserId(int userId, {int limit = 10}) async {
    try {
      // queryParameters otomatis di-encode ke URL
      final response = await _dio.get(
        '/posts',
        queryParameters: {
          'userId': userId, // Filter by userId
          '_limit': limit, // Limit jumlah results
        },
      );

      final List<Post> posts = (response.data as List)
          .map((json) => Post.fromJson(json))
          .toList();

      return posts;
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    } catch (e) {
      print('Unexpected error in getPostsByUserId: $e');
      rethrow;
    }
  }

  // ============================================================
  // Helper: Error Handling
  // ============================================================
  /// Helper method untuk handle berbagai jenis DioException
  void _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        // Timeout saat mencoba connect ke server
        print('Connection timeout - Server tidak merespon');
        break;
      case DioExceptionType.sendTimeout:
        // Timeout saat mengirim request
        print('Send timeout - Gagal mengirim data');
        break;
      case DioExceptionType.receiveTimeout:
        // Timeout saat menerima response
        print('Receive timeout - Server terlalu lama merespon');
        break;
      case DioExceptionType.badResponse:
        // Response dengan status code error (4xx, 5xx)
        print('Bad response - Status: ${e.response?.statusCode}');
        print('Response data: ${e.response?.data}');
        break;
      case DioExceptionType.cancel:
        // Request dibatalkan
        print('Request cancelled');
        break;
      case DioExceptionType.connectionError:
        // Masalah koneksi (no internet, DNS error, dll)
        print('Connection error - Cek koneksi internet');
        break;
      case DioExceptionType.badCertificate:
        // SSL certificate bermasalah
        print('Bad certificate - SSL error');
        break;
      case DioExceptionType.unknown:
        // Error tidak diketahui
        print('Unknown error: ${e.message}');
        break;
    }
  }
}

// ============================================================================
// BAGIAN 4: UI WIDGET (Contoh Implementasi di Flutter)
// ============================================================================
// Ini adalah contoh bagaimana menggunakan service layer di UI Flutter

/// Main app
void main() {
  // runApp() adalah entry point aplikasi Flutter
  runApp(const MyApp());
}

/// Root widget aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HTTP Requests Demo', // Title aplikasi
      theme: ThemeData(
        primarySwatch: Colors.blue, // Theme color
        useMaterial3: true, // Pakai Material Design 3
      ),
      home: const HttpRequestsDemo(), // Home screen
      debugShowCheckedModeBanner: false, // Hilangkan banner debug
    );
  }
}

/// Main screen untuk demo HTTP requests
class HttpRequestsDemo extends StatefulWidget {
  const HttpRequestsDemo({super.key});

  @override
  State<HttpRequestsDemo> createState() => _HttpRequestsDemoState();
}

class _HttpRequestsDemoState extends State<HttpRequestsDemo> {
  // Instance service untuk HTTP operations
  final PostServiceHttp _httpService = PostServiceHttp();
  final PostServiceDio _dioService = PostServiceDio();

  // State variables untuk menyimpan data dan status
  List<Post> _posts = []; // List posts yang akan ditampilkan
  bool _isLoading = false; // Flag untuk loading state
  String _errorMessage = ''; // Pesan error jika ada
  bool _useDio = false; // Toggle antara http dan dio

  // ============================================================
  // Lifecycle Methods
  // ============================================================

  @override
  void initState() {
    super.initState();
    // initState() dipanggil sekali saat widget pertama kali dibuat
    // Cocok untuk initial data loading
    _fetchPosts(); // Load data saat pertama kali buka screen
  }

  // ============================================================
  // Data Fetching Methods
  // ============================================================

  /// Fetch semua posts dari API
  Future<void> _fetchPosts() async {
    // Set loading state
    setState(() {
      _isLoading = true; // Tampilkan loading indicator
      _errorMessage = ''; // Clear error message
    });

    try {
      // Fetch data menggunakan service (http atau dio)
      final posts = _useDio
          ? await _dioService.getPosts() // Pakai Dio
          : await _httpService.getPosts(); // Pakai HTTP

      // Update state dengan data yang didapat
      setState(() {
        _posts = posts; // Simpan posts ke state
        _isLoading = false; // Hide loading indicator
      });
    } catch (e) {
      // Jika error, tampilkan pesan error
      setState(() {
        _errorMessage = 'Failed to load posts: $e';
        _isLoading = false;
      });
    }
  }

  /// Fetch single post by ID
  Future<void> _fetchSinglePost(int id) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final post = _useDio
          ? await _dioService.getPostById(id)
          : await _httpService.getPostById(id);

      // Show post detail in dialog
      if (mounted) {
        // mounted check apakah widget masih ada (belum di-dispose)
        _showPostDialog(post);
      }

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to load post: $e';
        _isLoading = false;
      });
    }
  }

  /// Create new post
  Future<void> _createPost() async {
    // Buat post baru dengan data dummy
    final newPost = Post(
      userId: 1,
      id: 0, // ID akan di-generate oleh server
      title: 'New Post from Flutter',
      body: 'This is a test post created at ${DateTime.now()}',
    );

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final createdPost = _useDio
          ? await _dioService.createPost(newPost)
          : await _httpService.createPost(newPost);

      // Tampilkan success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Post created with ID: ${createdPost.id}'),
            backgroundColor: Colors.green,
          ),
        );
      }

      // Refresh list
      _fetchPosts();
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to create post: $e';
        _isLoading = false;
      });
    }
  }

  /// Update existing post
  Future<void> _updatePost(int id) async {
    // Data untuk update
    final updatedPost = Post(
      userId: 1,
      id: id,
      title: 'Updated Post Title',
      body: 'This post was updated at ${DateTime.now()}',
    );

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final post = _useDio
          ? await _dioService.updatePost(id, updatedPost)
          : await _httpService.updatePost(id, updatedPost);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Post ${post.id} updated successfully'),
            backgroundColor: Colors.blue,
          ),
        );
      }

      _fetchPosts();
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to update post: $e';
        _isLoading = false;
      });
    }
  }

  /// Delete post
  Future<void> _deletePost(int id) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final success = _useDio
          ? await _dioService.deletePost(id)
          : await _httpService.deletePost(id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(success ? 'Post deleted' : 'Failed to delete post'),
            backgroundColor: success ? Colors.orange : Colors.red,
          ),
        );
      }

      _fetchPosts();
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to delete post: $e';
        _isLoading = false;
      });
    }
  }

  // ============================================================
  // UI Helper Methods
  // ============================================================

  /// Show post detail in dialog
  void _showPostDialog(Post post) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Post #${post.id}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                post.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(post.body),
              const SizedBox(height: 12),
              Text(
                'User ID: ${post.userId}',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // Build UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar di bagian atas
      appBar: AppBar(
        title: const Text('HTTP Requests Demo'),
        actions: [
          // Toggle antara http dan dio
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(_useDio ? 'Dio' : 'HTTP'),
                Switch(
                  value: _useDio,
                  onChanged: (value) {
                    setState(() {
                      _useDio = value;
                    });
                    _fetchPosts(); // Fetch ulang dengan service yang baru
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      // Body - tampilkan loading, error, atau list posts
      body: _buildBody(),

      // Floating action button untuk actions
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Button untuk create post
          FloatingActionButton(
            heroTag: 'create',
            onPressed: _isLoading ? null : _createPost,
            tooltip: 'Create Post',
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 12),
          // Button untuk refresh
          FloatingActionButton(
            heroTag: 'refresh',
            onPressed: _isLoading ? null : _fetchPosts,
            tooltip: 'Refresh',
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  /// Build body berdasarkan state
  Widget _buildBody() {
    // Jika loading, tampilkan loading indicator
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(), // Loading spinner
      );
    }

    // Jika ada error, tampilkan error message
    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _fetchPosts,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // Jika list kosong, tampilkan empty state
    if (_posts.isEmpty) {
      return const Center(
        child: Text('No posts available'),
      );
    }

    // Tampilkan list posts
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _posts.length, // Jumlah items
      itemBuilder: (context, index) {
        final post = _posts[index]; // Ambil post di index tertentu

        // Card untuk setiap post
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          child: ListTile(
            // Leading: avatar dengan ID post
            leading: CircleAvatar(
              child: Text('${post.id}'),
            ),

            // Title: judul post
            title: Text(
              post.title,
              maxLines: 2, // Maksimal 2 baris
              overflow: TextOverflow.ellipsis, // Tambah ... jika kepanjangan
            ),

            // Subtitle: sebagian body
            subtitle: Text(
              post.body,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            // Trailing: action buttons
            trailing: PopupMenuButton<String>(
              onSelected: (value) {
                // Handle menu selection
                switch (value) {
                  case 'view':
                    _fetchSinglePost(post.id);
                    break;
                  case 'edit':
                    _updatePost(post.id);
                    break;
                  case 'delete':
                    _deletePost(post.id);
                    break;
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'view',
                  child: Text('View Detail'),
                ),
                const PopupMenuItem(
                  value: 'edit',
                  child: Text('Edit'),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Text('Delete'),
                ),
              ],
            ),

            // onTap: tampilkan detail saat card diklik
            onTap: () => _fetchSinglePost(post.id),
          ),
        );
      },
    );
  }
}

// ============================================================================
// RANGKUMAN PEMBELAJARAN
// ============================================================================
// 
// ✅ KONSEP YANG SUDAH DIPELAJARI:
// 1. HTTP Methods (GET, POST, PUT, PATCH, DELETE)
// 2. Package 'http' (basic HTTP client)
// 3. Package 'dio' (advanced HTTP client dengan interceptor)
// 4. Model class untuk parsing JSON
// 5. Service layer pattern (pemisahan logic API dari UI)
// 6. Async/await untuk asynchronous operations
// 7. Error handling dengan try-catch
// 8. Loading state management di Flutter
// 9. FutureBuilder alternative (manual setState)
// 10. Interceptors untuk logging dan custom logic
// 
// ✅ BEST PRACTICES:
// 1. Selalu gunakan service layer (jangan HTTP di widget)
// 2. Buat model class untuk type safety
// 3. Handle error dengan proper try-catch
// 4. Tampilkan loading state ke user
// 5. Set timeout untuk request
// 6. Gunakan const untuk widget yang immutable
// 7. Check mounted sebelum setState setelah async operation
// 8. Log request/response untuk debugging
// 9. Gunakan CancelToken untuk request yang bisa dibatalkan
// 10. Pisahkan concerns: Model, Service, UI
// 
// ✅ KAPAN PAKAI APA:
// - Gunakan 'http' untuk: belajar konsep, project sederhana, prototype
// - Gunakan 'dio' untuk: production app, butuh interceptor, upload file
// 
// ✅ NEXT STEPS:
// 1. Pelajari JSON Parsing dengan json_serializable/freezed
// 2. Implementasi State Management (Provider/Riverpod) untuk manage API data
// 3. Tambahkan caching dengan SharedPreferences atau Hive
// 4. Implementasi refresh token pattern untuk authentication
// 5. Gunakan pagination untuk data yang banyak
// 
// ============================================================================
