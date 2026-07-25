import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../providers/settings_providers.dart';


/// A root-level overlay that enforces App Lock on cold start and timeouts.
class AppLockOverlay extends ConsumerStatefulWidget {
  const AppLockOverlay({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<AppLockOverlay> createState() => _AppLockOverlayState();
}

class _AppLockOverlayState extends ConsumerState<AppLockOverlay>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  bool _isLocked = false;
  DateTime? _pausedAt;
  bool _isObscured = false;
  
  String _pin = '';
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation = Tween<double>(begin: 0, end: 24)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_shakeController);

    _checkInitialLock();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _checkInitialLock() async {
    // Wait for settings to load
    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    if (settings.pinHash != null && mounted) {
      setState(() => _isLocked = true);
      _tryBiometricUnlock();
    }
  }

  Future<void> _tryBiometricUnlock() async {
    final service = ref.read(appLockServiceProvider);
    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    
    if (settings.biometricEnabled && await service.isBiometricAvailable()) {
      final success = await service.authenticateBiometric();
      if (success && mounted) {
        setState(() => _isLocked = false);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.hidden) {
      // Obscure app for app switcher
      final settings = ref.read(settingsStreamProvider).valueOrNull;
      if (settings?.pinHash != null) {
        setState(() => _isObscured = true);
      }
    } else if (state == AppLifecycleState.paused) {
      _pausedAt = DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      setState(() => _isObscured = false);
      
      final settings = ref.read(settingsStreamProvider).valueOrNull;
      if (settings?.pinHash != null && _pausedAt != null) {
        final timeout = Duration(minutes: settings!.lockTimeoutMinutes);
        if (DateTime.now().difference(_pausedAt!) > timeout) {
          setState(() {
            _isLocked = true;
            _pin = '';
          });
          _tryBiometricUnlock();
        }
      }
      _pausedAt = null;
    }
  }

  void _onKeyPress(String key) {
    if (_pin.length < 4) {
      setState(() {
        _pin += key;
      });

      if (_pin.length == 4) {
        _verifyPin();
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

  Future<void> _verifyPin() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final isValid = await ref.read(appLockServiceProvider).verifyPin(_pin);
    
    if (isValid && mounted) {
      setState(() {
        _isLocked = false;
        _pin = '';
      });
    } else {
      _shakeController.forward(from: 0).then((_) {
        if (mounted) setState(() => _pin = '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLocked && !_isObscured) {
      return widget.child;
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final accent = isDark ? AppColors.accentPrimaryDark : AppColors.accentPrimaryLight;

    return Stack(
      children: [
        // Ensure child doesn't leak memory state when totally hidden
        if (!_isObscured) widget.child, 
        
        Material(
          child: Container(
            color: bg,
            child: SafeArea(
              child: _isObscured && !_isLocked
                  ? const Center(
                      child: Icon(Icons.spa_outlined, size: 64, color: Colors.grey))
                  : Column(
                      children: [
                        const Spacer(),
                        Icon(Icons.lock_outline, size: 48, color: accent),
                        const SizedBox(height: 24),
                        Text('Enter PIN', style: AppTypography.h2(textPrimary)),
                        const SizedBox(height: 48),
                        AnimatedBuilder(
                          animation: _shakeAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(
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
                                      color: isFilled ? accent : textSecondary.withAlpha(60),
                                    ),
                                  );
                                }),
                              ),
                            );
                          },
                        ),
                        const Spacer(),
                        _LockKeypad(
                          onKeyPress: _onKeyPress,
                          onDelete: _onDelete,
                          textColor: textPrimary,
                        ),
                        const SizedBox(height: 48),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LockKeypad extends StatelessWidget {
  const _LockKeypad({
    required this.onKeyPress,
    required this.onDelete,
    required this.textColor,
  });

  final ValueChanged<String> onKeyPress;
  final VoidCallback onDelete;
  final Color textColor;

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
