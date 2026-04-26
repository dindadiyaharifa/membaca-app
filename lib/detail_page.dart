import 'package:flutter/material.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:book_app/book.dart';
import 'package:book_app/reader_page.dart';

class DetailPage extends StatefulWidget {
  final Book book;
  const DetailPage({super.key, required this.book});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Book book;

  @override
  void initState() {
    super.initState();
    book = widget.book;
  }

  Future<void> _downloadPdf(BuildContext context) async {
    // Simpan context awal karena akan digunakan setelah async
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    // Tampilkan loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final bytes = await rootBundle.load(book.content);
      final buffer = bytes.buffer.asUint8List();
      final fileName = book.name.replaceAll(' ', '_') + '.pdf';

      // Gunakan MimeType.other dan tentukan ekstensi
      final filePath = await FileSaver.instance.saveFile(
        name: fileName,
        bytes: buffer,
        ext: 'pdf',
        mimeType: MimeType.other,
      );

      // Tutup dialog loading jika masih mounted
      if (mounted) {
        navigator.pop(); // tutup dialog
        scaffoldMessenger.showSnackBar(
          SnackBar(content: Text('File disimpan di $filePath')),
        );
      }
    } catch (e) {
      if (mounted) {
        navigator.pop(); // tutup dialog
        scaffoldMessenger.showSnackBar(
          SnackBar(content: Text('Gagal download: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.name),
        backgroundColor: const Color.fromARGB(255, 201, 249, 255),
        foregroundColor: const Color.fromARGB(255, 61, 61, 61),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(book.image, height: 200),
            const SizedBox(height: 16),
            Text(
              book.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  bookInfo(book.rate.toString(), "Rating"),
                  bookInfo(book.page.toString(), "Halaman"),
                  bookInfo(book.language, "Bahasa"),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Text(
              book.description,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ReaderPage(book: book),
                      ),
                    );
                  },
                  icon: const Icon(Icons.menu_book),
                  label: const Text('Baca'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 201, 249, 255),
                    foregroundColor: const Color(0xFF333333),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                const SizedBox(width: 16),
                if (book.contentType == ContentType.pdf)
                  ElevatedButton.icon(
                    onPressed: () => _downloadPdf(context),
                    icon: const Icon(Icons.download),
                    label: const Text('Download'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 201, 249, 255),
                      foregroundColor: const Color(0xFF333333),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget bookInfo(String value, String label) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 2.0),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    ),
  );
}