import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../providers/settings_providers.dart';

/// App Lock Setup screen — wireframe §10.16
class AppLockSetupScreen extends ConsumerStatefulWidget {
  const AppLockSetupScreen({super.key});

  @override
  ConsumerState<AppLockSetupScreen> createState() => _AppLockSetupScreenState();
}

class _AppLockSetupScreenState extends ConsumerState<AppLockSetupScreen>
    with SingleTickerProviderStateMixin {
  String _pin = '';
  String? _firstPin;
  bool _isConfirming = false;
  bool _hasHardwareBiometrics = false;
  
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 24)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_shakeController);

    // Check for hardware biometrics
    Future.microtask(() async {
      final available = await ref.read(appLockServiceProvider).isBiometricAvailable();
      if (mounted) {
        setState(() {
          _hasHardwareBiometrics = available;
        });
      }
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKeyPress(String key) {
    if (_pin.length < 4) {
      setState(() {
        _pin += key;
      });

      if (_pin.length == 4) {
        _onPinComplete();
      }
    }
  }

  void _onDelete() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin = _pin.substring(0, _pin.length - 1);
      });
    }
  }

  Future<void> _onPinComplete() async {
    // Brief pause for UX so user sees 4th dot filled
    await Future.delayed(const Duration(milliseconds: 200));

    final service = ref.read(appLockServiceProvider);
    final settingsAsync = ref.read(settingsStreamProvider).valueOrNull;
    final isCurrentlyLocked = settingsAsync?.pinHash != null;

    if (isCurrentlyLocked) {
      // User is trying to remove or change the PIN, must verify first
      final isValid = await service.verifyPin(_pin);
      if (isValid) {
        // Unlock / Remove PIN
        await service.clearPin();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('App lock removed')),
          );
          Navigator.pop(context);
        }
      } else {
        _shakeError();
      }
    } else {
      // User is setting up a new PIN
      if (!_isConfirming) {
        setState(() {
          _firstPin = _pin;
          _pin = '';
          _isConfirming = true;
        });
      } else {
        if (_pin == _firstPin) {
          await service.setupPin(_pin);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('App lock enabled')),
            );
            Navigator.pop(context);
          }
        } else {
          _shakeError();
          setState(() {
            _pin = '';
            _firstPin = null;
            _isConfirming = false;
          });
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('PINs did not match. Try again.')),
            );
          }
        }
      }
    }
  }

  void _shakeError() {
    _shakeController.forward(from: 0).then((_) {
      setState(() {
        _pin = '';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary =
        isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    final settingsAsync = ref.watch(settingsStreamProvider);
    final isCurrentlyLocked = settingsAsync.valueOrNull?.pinHash != null;
    final isBiometricEnabled = settingsAsync.valueOrNull?.biometricEnabled ?? false;

    String instruction;
    if (isCurrentlyLocked) {
      instruction = 'Enter current PIN to disable app lock';
    } else if (_isConfirming) {
      instruction = 'Confirm your new PIN';
    } else {
      instruction = 'Set a 4-digit PIN';
    }

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Icon(Icons.lock_outline, size: 48, color: accent),
            const SizedBox(height: AppSpacing.s24),
            Text(
              instruction,
              style: AppTypography.h2(textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s48),
            // Animated Shake Dots
            AnimatedBuilder(
              animation: _shakeAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(
                    // Sine wave for shake effect
                    _shakeAnimation.value * (1 - _shakeAnimation.value / 24),
                    0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      final isFilled = index < _pin.length;
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isFilled
                              ? accent
                              : textSecondary.withAlpha(60),
                        ),
                      );
                    }),
                  ),
                );
              },
            ),
            const Spacer(),
            
            // Biometric Toggle (only show if locked and device supports it)
            if (isCurrentlyLocked && _hasHardwareBiometrics)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                child: SwitchListTile(
                  title: Text('Use Face ID / Fingerprint', style: AppTypography.body(textPrimary)),
                  value: isBiometricEnabled,
                  activeThumbColor: accent,
                  activeTrackColor: accent.withAlpha(100),
                  onChanged: (val) {
                    ref.read(appLockServiceProvider).setBiometricEnabled(val);
                  },
                ),
              ),

            const SizedBox(height: AppSpacing.s24),
            // Keypad
            _Keypad(
              onKeyPress: _onKeyPress,
              onDelete: _onDelete,
              textColor: textPrimary,
              accentColor: accent,
            ),
            const SizedBox(height: AppSpacing.s48),
          ],
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({
    required this.onKeyPress,
    required this.onDelete,
    required this.textColor,
    required this.accentColor,
  });

  final ValueChanged<String> onKeyPress;
  final VoidCallback onDelete;
  final Color textColor;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48),
      child: Column(
        children: [
          _buildRow(['1', '2', '3']),
          const SizedBox(height: 24),
          _buildRow(['4', '5', '6']),
          const SizedBox(height: 24),
          _buildRow(['7', '8', '9']),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 64, height: 64),
              _KeypadButton(
                text: '0',
                textColor: textColor,
                onTap: () => onKeyPress('0'),
              ),
              SizedBox(
                width: 64,
                height: 64,
                child: IconButton(
                  icon: Icon(Icons.backspace_outlined, color: textColor),
                  onPressed: onDelete,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: keys.map((k) {
        return _KeypadButton(
          text: k,
          textColor: textColor,
          onTap: () => onKeyPress(k),
        );
      }).toList(),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  const _KeypadButton({
    required this.text,
    required this.textColor,
    required this.onTap,
  });

  final String text;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 64,
        height: 64,
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
