import 'dart:convert';
import 'dart:typed_data';

import 'package:flashmind/models/ai_source_file.dart';
import 'package:flashmind/services/ai_source_file_rules.dart';
import 'package:flashmind/services/card_form_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CardFormRules', () {
    test('evaluate mendeteksi sisi yang kosong dan valid', () {
      expect(CardFormRules.evaluate('   ', ''), CardFormIssue.both);
      expect(CardFormRules.evaluate('', 'Jawaban'), CardFormIssue.frontOnly);
      expect(CardFormRules.evaluate('Pertanyaan', '  '), CardFormIssue.backOnly);
      expect(
        CardFormRules.evaluate('Pertanyaan', 'Jawaban'),
        CardFormIssue.none,
      );
    });

    test('footerError menampilkan pesan sesuai sisi dan status showError', () {
      expect(
        CardFormRules.footerError(
          isBack: false,
          showError: false,
          front: '',
          back: '',
        ),
        isNull,
      );
      expect(
        CardFormRules.footerError(
          isBack: false,
          showError: true,
          front: '',
          back: '',
        ),
        'Sisi depan dan belakang perlu diisi',
      );
      expect(
        CardFormRules.footerError(
          isBack: false,
          showError: true,
          front: '',
          back: 'Jawaban',
        ),
        'Sisi depan perlu diisi',
      );
      expect(
        CardFormRules.footerError(
          isBack: true,
          showError: true,
          front: 'Pertanyaan',
          back: '',
        ),
        'Sisi belakang perlu diisi',
      );
    });
  });

  group('AiSourceFileRules', () {
    test('menerima file PDF dan DOCX dengan signature valid', () {
      final pdfBytes = Uint8List.fromList(utf8.encode('%PDF-1.4\nmateri'));
      final pdfCheck = AiSourceFileRules.check(
        name: 'materi.pdf',
        sizeInBytes: pdfBytes.length,
        bytes: pdfBytes,
      );
      expect(pdfCheck.isAccepted, isTrue);
      expect(pdfCheck.file?.type, AiSourceFileType.pdf);

      final docxBytes = Uint8List.fromList([
        0x50,
        0x4B,
        0x03,
        0x04,
        ...ascii.encode('word/document.xml'),
      ]);
      final docxCheck = AiSourceFileRules.check(
        name: 'catatan.DOCX',
        sizeInBytes: docxBytes.length,
        bytes: docxBytes,
      );
      expect(docxCheck.isAccepted, isTrue);
      expect(docxCheck.file?.type, AiSourceFileType.docx);
    });

    test('menolak ekstensi tidak didukung, file kosong, dan ukuran berlebih', () {
      final bytes = Uint8List.fromList(utf8.encode('%PDF-1.4'));

      final unsupported = AiSourceFileRules.check(
        name: 'gambar.png',
        sizeInBytes: bytes.length,
        bytes: bytes,
      );
      expect(unsupported.isAccepted, isFalse);
      expect(unsupported.error, AiSourceFileRules.unsupportedMessage);

      final empty = AiSourceFileRules.check(
        name: 'kosong.pdf',
        sizeInBytes: 0,
        bytes: Uint8List(0),
      );
      expect(empty.isAccepted, isFalse);
      expect(empty.error, AiSourceFileRules.emptyMessage);

      final tooLarge = AiSourceFileRules.check(
        name: 'besar.pdf',
        sizeInBytes: AiSourceFileRules.maxSizeInBytes + 1,
        bytes: bytes,
      );
      expect(tooLarge.isAccepted, isFalse);
      expect(tooLarge.error, AiSourceFileRules.tooLargeMessage);
    });

    test('menolak file dengan isi yang tidak sesuai ekstensinya', () {
      final fakePdf = Uint8List.fromList(utf8.encode('teks biasa bukan pdf'));
      final pdfCheck = AiSourceFileRules.check(
        name: 'palsu.pdf',
        sizeInBytes: fakePdf.length,
        bytes: fakePdf,
      );
      expect(pdfCheck.isAccepted, isFalse);
      expect(
        pdfCheck.error,
        AiSourceFileRules.invalidContentMessage(AiSourceFileType.pdf),
      );

      final fakeDocx = Uint8List.fromList([0x50, 0x4B, 0x03, 0x04, 0x00, 0x01]);
      final docxCheck = AiSourceFileRules.check(
        name: 'palsu.docx',
        sizeInBytes: fakeDocx.length,
        bytes: fakeDocx,
      );
      expect(docxCheck.isAccepted, isFalse);
      expect(
        docxCheck.error,
        AiSourceFileRules.invalidContentMessage(AiSourceFileType.docx),
      );
    });
  });
}
