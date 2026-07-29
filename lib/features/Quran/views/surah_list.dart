import 'package:flutter/material.dart';
import 'package:islamic_app/features/Quran/models/surah_model.dart';
import 'package:islamic_app/features/Quran/services/quran_hive_service.dart';
import 'package:islamic_app/features/Quran/services/quran_service.dart';
import 'package:islamic_app/features/Quran/views/surah_details.dart';
import 'package:islamic_app/features/Quran/widgets/surah_card.dart';
import 'package:islamic_app/features/Quran/widgets/quran_stats_banner.dart';
import 'package:islamic_app/features/prayer_time/widgets/prayer_header.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});

  @override
  State<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  late final QuranService _quranService;
  List<Surah> _surahs = [];
  bool _isLoading = true;
  String? _error;
  Map<String, dynamic>? _lastRead;

  final List<Color> _cardColors = [
    const Color(0xFFFFF8E7),
    const Color(0xFFEFF6F0),
    const Color(0xFFF0F4FF),
    const Color(0xFFFFF0F5),
  ];

  @override
  void initState() {
    super.initState();
    _quranService = QuranService();
    _fetchSurahs();
    _lastRead = QuranHiveService.getLastRead();
  }

  Future<void> _fetchSurahs() async {
    try {
      final surahs = await _quranService.getAllSurahs();
      setState(() {
        _surahs = surahs;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF6EC),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF3D3522)),
            )
          : _error != null
              ? Center(child: Text('حدث خطأ: $_error'))
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Header(
                          boldText: 'Quran',
                          normalText: 'Read and reflect',
                        ),
                      ),
                    ),

                    if (_lastRead != null)
                      SliverToBoxAdapter(
                        child: _ContinueReadingCard(
                          surahName: _lastRead!['surahName'],
                          ayahNumber: _lastRead!['ayahNumber'],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SurahDetailScreen(
                                surahNumber: _lastRead!['surahNumber'],
                                surahName: _lastRead!['surahName'],
                              ),
                            ),
                          ),
                        ),
                      ),

                    const SliverToBoxAdapter(child: QuranStatsBanner()),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final surah = _surahs[index];
                            return SurahCard(
                              surah: surah,
                              color: _cardColors[index % _cardColors.length],
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => SurahDetailScreen(
                                    surahNumber: surah.number,
                                    surahName: surah.name,
                                  ),
                                ),
                              ),
                            );
                          },
                          childCount: _surahs.length,
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  final String surahName;
  final int ayahNumber;
  final VoidCallback onTap;

  const _ContinueReadingCard({
    required this.surahName,
    required this.ayahNumber,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3D3522), Color(0xFF6B5C38)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha:0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Continue Reading',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      surahName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Ayah $ayahNumber',
                      style: const TextStyle(
                        color: Color(0xFFD4C5A0),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white60,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}