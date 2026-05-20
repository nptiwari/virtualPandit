import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/mantra_model.dart';
import '../../../core/services/mock_data_service.dart';

class MantraPlayerScreen extends StatefulWidget {
  final String mantraId;
  const MantraPlayerScreen({super.key, required this.mantraId});

  @override
  State<MantraPlayerScreen> createState() => _MantraPlayerScreenState();
}

class _MantraPlayerScreenState extends State<MantraPlayerScreen> {
  MantraModel? _mantra;
  bool _loading = true;
  bool _isPlaying = false;
  double _position = 0;
  Timer? _timer;

  static const _bg = Color(0xFFEEFCFD);
  static const _cardBg = Colors.white;
  static const _accent = Color(0xFFE67E22);
  static const _white = Color(0xFF1A1A1A);
  static const _muted = Color(0xFF888888);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final m = await MockDataService.instance.getMantraById(widget.mantraId);
    if (mounted) setState(() { _mantra = m; _loading = false; });
  }

  void _togglePlay() {
    if (_mantra == null) return;
    if (_isPlaying) {
      _timer?.cancel();
      setState(() => _isPlaying = false);
    } else {
      setState(() => _isPlaying = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) { t.cancel(); return; }
        setState(() {
          _position += 1;
          if (_position >= _mantra!.durationSeconds.toDouble()) {
            _position = _mantra!.durationSeconds.toDouble();
            _isPlaying = false;
            t.cancel();
          }
        });
      });
    }
  }

  void _seek(double v) {
    _timer?.cancel();
    setState(() { _position = v; _isPlaying = false; });
  }

  void _restart() {
    _timer?.cancel();
    setState(() { _position = 0; _isPlaying = false; });
  }

  String _fmt(double secs) {
    final s = secs.toInt();
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        backgroundColor: _bg,
        body: Center(
          child: CircularProgressIndicator(color: _accent),
        ),
      );
    }

    if (_mantra == null) {
      return Scaffold(
        backgroundColor: _bg,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: _muted),
              const SizedBox(height: 16),
              const Text(
                'Unable to load mantra. Please try again.',
                style: TextStyle(color: _muted),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => setState(() { _loading = true; _load(); }),
                child: const Text('Retry', style: TextStyle(color: _accent)),
              ),
            ],
          ),
        ),
      );
    }

    final m = _mantra!;
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top bar ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                      color: _white,
                    ),
                    onPressed: () => context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      m.category,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: _accent,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ── Mantra title ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                m.title,
                style: const TextStyle(
                  color: _white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Sanskrit + English (scrollable) ────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sanskrit text card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _cardBg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _accent.withAlpha(50),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        m.sanskritText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: _white,
                          fontSize: 20,
                          height: 2.2,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // English interpretation
                    Text(
                      m.englishInterpretation,
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 14,
                        height: 1.7,
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // ── Player controls ─────────────────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              decoration: const BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  // Progress bar
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: _accent,
                      inactiveTrackColor: const Color(0xFFDDE3E3),
                      thumbColor: _accent,
                      overlayColor: _accent.withAlpha(30),
                      trackHeight: 3,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                    ),
                    child: Slider(
                      value: _position,
                      min: 0,
                      max: m.durationSeconds.toDouble(),
                      onChanged: _seek,
                    ),
                  ),

                  // Timestamps
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(_fmt(_position),
                            style: const TextStyle(color: _muted, fontSize: 12)),
                        Text(_fmt(m.durationSeconds.toDouble()),
                            style: const TextStyle(color: _muted, fontSize: 12)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Controls row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Skip to start
                      _ControlButton(
                        icon: Icons.skip_previous_rounded,
                        size: 36,
                        onTap: _restart,
                        color: _muted,
                      ),

                      const SizedBox(width: 32),

                      // Play / Pause
                      GestureDetector(
                        onTap: _togglePlay,
                        child: Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: _accent,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: _accent.withAlpha(80),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            _isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 32),

                      // Skip to end (reset-like for mock)
                      _ControlButton(
                        icon: Icons.skip_next_rounded,
                        size: 36,
                        onTap: () {
                          _timer?.cancel();
                          setState(() {
                            _position = m.durationSeconds.toDouble();
                            _isPlaying = false;
                          });
                        },
                        color: _muted,
                      ),
                    ],
                  ),

                  // Progress dots
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 24,
                        height: 4,
                        decoration: BoxDecoration(
                          color: _accent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 6,
                        height: 4,
                        decoration: BoxDecoration(
                          color: const Color(0xFFCDD8D8),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 6,
                        height: 4,
                        decoration: BoxDecoration(
                          color: const Color(0xFFCDD8D8),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final VoidCallback onTap;
  final Color color;

  const _ControlButton({
    required this.icon,
    required this.size,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, size: size, color: color),
    );
  }
}
