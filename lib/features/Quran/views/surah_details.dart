import 'package:flutter/material.dart';
import 'package:islamic_app/features/Quran/models/ayah.dart';
import 'package:islamic_app/features/Quran/services/quran_hive_service.dart';
import 'package:islamic_app/features/Quran/services/quran_service.dart';
import 'package:islamic_app/features/Quran/widgets/ayah_rich_text.dart';

class SurahDetailScreen extends StatefulWidget {
  final int surahNumber;
  final String surahName;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    required this.surahName,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  late final QuranService _quranService;
  late final ScrollController _scrollController;
  List<Ayah> _ayahs = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _quranService = QuranService();
    _scrollController = ScrollController();
    _fetchAyahs();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchAyahs() async {
    try {
      final ayahs = await _quranService.getSurahAyahs(widget.surahNumber);
      setState(() {
        _ayahs = ayahs;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _onScroll() {
    if (_ayahs.isEmpty) return;

    final scrollRatio = _scrollController.offset /
        (_scrollController.position.maxScrollExtent + 1);
    final ayahIndex = (scrollRatio * _ayahs.length).floor().clamp(
          0,
          _ayahs.length - 1,
        );

    QuranHiveService.saveLastRead(
      surahNumber: widget.surahNumber,
      surahName: widget.surahName,
      ayahNumber: _ayahs[ayahIndex].numberInSurah,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBF6EC),
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.surahName,
          style: const TextStyle(
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFEDE8DC)),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: Color(0xFF3D3522),
            ),
          ),
        ),
        actions: [
          StatefulBuilder(
            builder: (context, setIconState) {
              final isFav = QuranHiveService.isFavourite(widget.surahNumber);
              return GestureDetector(
                onTap: () async {
                  await QuranHiveService.toggleFavourite(widget.surahNumber);
                  setIconState(() {});
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFEDE8DC)),
                  ),
                  child: Icon(
                    isFav ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    size: 18,
                    color: const Color(0xFF3D3522),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Color(0xFF3D3522)),
              )
            : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Text(
                        'حدث خطأ: $_error',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.red,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : NotificationListener<ScrollNotification>(
                    onNotification: (notification) {
                      if (notification is ScrollUpdateNotification) {
                        _onScroll();
                      }
                      return false;
                    },
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(24, 32, 24, 80),
                      child: AyahRichText(
                        ayahs: _ayahs,
                        surahNumber: widget.surahNumber,
                      ),
                    ),
                  ),
      ),
    );
  }
}