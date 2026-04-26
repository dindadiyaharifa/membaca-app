import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:book_app/book.dart'; // sesuaikan dengan path model Book

class ReaderPage extends StatelessWidget {
  final Book book;
  const ReaderPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.name),
        backgroundColor: const Color.fromARGB(255, 201, 249, 255),
      ),
      body: book.contentType == ContentType.text
          ? _buildTextView()
          : _buildPdfView(context),
    );
  }

  Widget _buildTextView() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Text(
          book.content,
          style: const TextStyle(fontSize: 16, height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }

  Widget _buildPdfView(BuildContext context) {
    return FutureBuilder<String>(
      future: _getPdfFilePath(book.content),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final filePath = snapshot.data!;
        return PDFView(
          filePath: filePath,
          enableSwipe: true,
          swipeHorizontal: true,
          autoSpacing: false,
          pageFling: true,
          onError: (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Gagal membuka PDF: $error')),
            );
          },
        );
      },
    );
  }

  // Fungsi untuk menyalin file PDF dari asset ke direktori sementara
  Future<String> _getPdfFilePath(String assetPath) async {
    final bytes = await rootBundle.load(assetPath);
    final tempDir = await getTemporaryDirectory();
    final tempFile = File('${tempDir.path}/temp_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await tempFile.writeAsBytes(bytes.buffer.asUint8List());
    return tempFile.path;
  }
}