import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const PerpustakaanApp());
}

class PerpustakaanApp extends StatelessWidget {
  const PerpustakaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dina Perpustakaan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F6F78),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        useMaterial3: true,
        fontFamily: 'Segoe UI',
      ),
      home: const LoginPage(),
    );
  }
}

class Book {
  final String title;
  final String author;
  final String category;
  final String year;
  final String coverUrl;
  final String description;
  final bool available;

  const Book({
    required this.title,
    required this.author,
    required this.category,
    required this.year,
    required this.coverUrl,
    required this.description,
    required this.available,
  });

  Book copyWith({bool? available}) {
    return Book(
      title: title,
      author: author,
      category: category,
      year: year,
      coverUrl: coverUrl,
      description: description,
      available: available ?? this.available,
    );
  }
}

final List<Book> kBooks = [
  Book(
    title: 'Laskar Pelangi',
    author: 'Andrea Hirata',
    category: 'Novel',
    year: '2005',
    coverUrl:
        'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=900&q=80',
    description: 'Kisah inspiratif tentang persahabatan dan pendidikan.',
    available: true,
  ),
  Book(
    title: 'Bumi Manusia',
    author: 'Pramoedya Ananta Toer',
    category: 'Novel',
    year: '1980',
    coverUrl:
        'https://images.unsplash.com/photo-1476275466078-4007374efbbe?auto=format&fit=crop&w=900&q=80',
    description: 'Perjalanan Minke dalam pusaran sejarah kolonial.',
    available: true,
  ),
  Book(
    title: 'Clean Code',
    author: 'Robert C. Martin',
    category: 'Teknologi',
    year: '2008',
    coverUrl:
        'https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=900&q=80',
    description: 'Panduan menulis kode yang rapi, mudah dibaca, dan terawat.',
    available: false,
  ),
  Book(
    title: 'Atomic Habits',
    author: 'James Clear',
    category: 'Pengembangan Diri',
    year: '2018',
    coverUrl:
        'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?auto=format&fit=crop&w=900&q=80',
    description: 'Langkah kecil yang konsisten untuk perubahan besar.',
    available: true,
  ),
  Book(
    title: 'Sapiens',
    author: 'Yuval Noah Harari',
    category: 'Sejarah',
    year: '2011',
    coverUrl:
        'https://images.unsplash.com/photo-1461360370896-922624d12aa1?auto=format&fit=crop&w=900&q=80',
    description: 'Ringkas perjalanan sejarah umat manusia.',
    available: true,
  ),
  Book(
    title: 'The Pragmatic Programmer',
    author: 'Andrew Hunt & David Thomas',
    category: 'Teknologi',
    year: '1999',
    coverUrl:
        'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=900&q=80',
    description: 'Prinsip praktis untuk menjadi pengembang yang efektif.',
    available: false,
  ),
  Book(
    title: 'Negeri 5 Menara',
    author: 'Ahmad Fuadi',
    category: 'Novel',
    year: '2009',
    coverUrl:
        'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&w=900&q=80',
    description: 'Man jadda wajada: kisah perjuangan santri bermimpi besar.',
    available: true,
  ),
  Book(
    title: 'Pengantar Ilmu Perpustakaan',
    author: 'Sulistyo-Basuki',
    category: 'Referensi',
    year: '1991',
    coverUrl:
        'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=900&q=80',
    description: 'Dasar-dasar dunia perpustakaan dan pengelolaan informasi.',
    available: true,
  ),
];

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    final name = _nameController.text.trim();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LibraryHomePage(userName: name)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEAF4F4), Color(0xFFF6F8F7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 980),
                child: LayoutBuilder(builder: (context, constraints) {
                  final wide = constraints.maxWidth > 800;
                  final form = _buildFormCard();
                  final hero = _buildHero();
                  if (wide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: hero),
                        const SizedBox(width: 32),
                        SizedBox(width: 420, child: form),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      hero,
                      const SizedBox(height: 24),
                      form,
                    ],
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF1F6F78),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.local_library_rounded,
                color: Colors.white, size: 34),
          ),
          const SizedBox(height: 20),
          const Text(
            'DINA Library',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E3D42),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Sistem Informasi Perpustakaan',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF1F6F78),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Masuk untuk menjelajahi katalog, mencari buku, dan melakukan pemesanan koleksi perpustakaan dengan mudah.',
            style: TextStyle(fontSize: 15, height: 1.7, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _FeatureChip(icon: Icons.search_rounded, label: 'Pencarian cepat'),
              _FeatureChip(icon: Icons.menu_book_rounded, label: 'Katalog lengkap'),
              _FeatureChip(icon: Icons.bookmark_add_rounded, label: 'Pesan buku'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE3ECEC)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Masuk ke Akun',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1E3D42),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Silakan masuk untuk melanjutkan.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: _inputDecoration(
                label: 'Nama Pengguna',
                hint: 'Masukkan nama Anda',
                icon: Icons.person_outline_rounded,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Nama pengguna wajib diisi';
                }
                if (v.trim().length < 3) {
                  return 'Nama minimal 3 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscure,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _login(),
              decoration: _inputDecoration(
                label: 'Kata Sandi',
                hint: 'Masukkan kata sandi',
                icon: Icons.lock_outline_rounded,
                suffix: IconButton(
                  tooltip: _obscure ? 'Tampilkan' : 'Sembunyikan',
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) {
                  return 'Kata sandi wajib diisi';
                }
                if (v.length < 6) {
                  return 'Kata sandi minimal 6 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Demo: gunakan nama apa saja dan kata sandi minimal 6 karakter.'),
                    ),
                  );
                },
                child: const Text('Lupa kata sandi?'),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _loading ? null : _login,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1F6F78),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text(
                      'Masuk',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Demo: masukkan nama apa saja dan kata sandi minimal 6 karakter.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.black45),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      filled: true,
      fillColor: const Color(0xFFF7FAFA),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDCE7E7)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDCE7E7)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF1F6F78), width: 1.5),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFDCEAEA)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF1F6F78)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF1E3D42),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
