import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'fancy_widgets.dart';

class AdultGateCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String expectedPin;
  final VoidCallback onUnlocked;
  final int mathA;
  final int mathB;

  const AdultGateCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.expectedPin,
    required this.onUnlocked,
    this.mathA = 14,
    this.mathB = 6,
  });

  @override
  State<AdultGateCard> createState() => _AdultGateCardState();
}

class _AdultGateCardState extends State<AdultGateCard> {
  final _mathController = TextEditingController();
  final _pinController = TextEditingController();

  int _failedAttempts = 0;
  int _lockoutSeconds = 0;
  Timer? _lockoutTimer;
  String? _errorText;

  static const int maxAttempts = 3;

  @override
  void dispose() {
    _lockoutTimer?.cancel();
    _mathController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _startLockout() {
    setState(() {
      _lockoutSeconds = 30;
      _errorText = 'Too many failed attempts. Locked for 30s.';
    });
    _lockoutTimer?.cancel();
    _lockoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _lockoutSeconds -= 1;
        if (_lockoutSeconds <= 0) {
          _lockoutSeconds = 0;
          _failedAttempts = 0;
          _errorText = null;
          timer.cancel();
        }
      });
    });
  }

  void _verify() {
    if (_lockoutSeconds > 0) return;

    final expectedMath = widget.mathA * widget.mathB;
    final enteredMath = int.tryParse(_mathController.text.trim());
    final enteredPin = _pinController.text.trim();

    if (enteredMath == expectedMath && enteredPin == widget.expectedPin) {
      setState(() {
        _errorText = null;
        _failedAttempts = 0;
      });
      widget.onUnlocked();
      return;
    }

    _failedAttempts += 1;
    if (_failedAttempts >= maxAttempts) {
      _startLockout();
    } else {
      final remaining = maxAttempts - _failedAttempts;
      setState(() {
        _errorText =
            'Incorrect math answer or PIN. $remaining ${remaining == 1 ? 'try' : 'tries'} left.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final locked = _lockoutSeconds > 0;
    return FancyCard(
      padding: const EdgeInsets.all(20),
      color: Colors.white.withValues(alpha: 0.97),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EEFF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  locked ? Icons.lock_clock_rounded : Icons.verified_user_rounded,
                  color: locked ? const Color(0xFFFF6A88) : AppColors.deepPurple,
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F4FC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.calculate_rounded, color: AppColors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  'Adult Check: What is ${widget.mathA} × ${widget.mathB}?',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _mathController,
            enabled: !locked,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Math Answer',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pinController,
            enabled: !locked,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Secure PIN',
              border: OutlineInputBorder(),
            ),
          ),
          if (_errorText != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFECEF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline_rounded, color: Color(0xFFD92B56), size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      locked
                          ? 'Locked for ${_lockoutSeconds}s due to too many failed attempts.'
                          : _errorText!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFD92B56),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: locked ? null : _verify,
              icon: Icon(locked ? Icons.lock_clock_rounded : Icons.lock_open_rounded),
              label: Text(
                locked ? 'Locked (${_lockoutSeconds}s)' : 'Unlock Section',
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
