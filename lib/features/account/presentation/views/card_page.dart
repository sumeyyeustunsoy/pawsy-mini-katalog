import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../../domain/entities/pawsy_order.dart';
import '../viewmodels/account_view_model.dart';

class CardPage extends StatefulWidget {
  const CardPage({
    super.key,
    required this.accountViewModel,
    this.cartViewModel,
    this.checkout = false,
  });

  final AccountViewModel accountViewModel;
  final CartViewModel? cartViewModel;
  final bool checkout;

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _holder;
  final _number = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _holder = TextEditingController(
      text: widget.accountViewModel.profile.cardHolder,
    );
  }

  @override
  void dispose() {
    _holder.dispose();
    _number.dispose();
    _expiry.dispose();
    _cvv.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final digits = _number.text.replaceAll(RegExp(r'\D'), '');
    try {
      // Deliberately persist only the holder and last four digits. The full
      // card number, expiration date, and CVV are never stored.
      await widget.accountViewModel.saveCard(
        holder: _holder.text,
        lastFour: digits.substring(digits.length - 4),
      );
      if (!mounted) return;
      if (widget.checkout) {
        final cart = widget.cartViewModel!;
        await widget.accountViewModel.placeDemoOrder(
          items: cart.items
              .map(
                (line) => PawsyOrderItem(
                  name: line.product.name,
                  quantity: line.quantity,
                  unitPrice: line.product.price,
                ),
              )
              .toList(growable: false),
          total: cart.total,
        );
        cart.clear();
        if (!mounted) return;
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            final english = AppSettingsScope.of(dialogContext).isEnglish;
            return AlertDialog(
              icon: const Icon(
                Icons.check_circle_rounded,
                color: Colors.green,
                size: 42,
              ),
              title: Text(
                english ? 'Demo order created' : 'Demo siparişin oluşturuldu',
              ),
              content: Text(
                english
                    ? 'Your order is now in order history. No payment was charged.'
                    : 'Siparişin profilindeki sipariş geçmişine eklendi. Gerçek ödeme alınmadı.',
              ),
              actions: [
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(english ? 'Done' : 'Tamam'),
                ),
              ],
            );
          },
        );
        if (mounted) Navigator.of(context).popUntil(ModalRoute.withName('/'));
      } else {
        Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final english = AppSettingsScope.of(context).isEnglish;
    final cart = widget.cartViewModel;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.checkout
              ? (english ? 'Demo payment' : 'Demo ödeme')
              : (english ? 'Update card' : 'Kart bilgilerim'),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF24594B), Color(0xFF397A5F)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.credit_card_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _number.text.isEmpty
                          ? '••••  ••••  ••••  ••••'
                          : _maskedNumber(_number.text),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _holder.text.isEmpty
                          ? (english ? 'CARD HOLDER' : 'KART SAHİBİ')
                          : _holder.text.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (widget.checkout && cart != null)
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  tileColor: PawsyPalette.soft(context),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: Text(english ? 'Demo total' : 'Ödenecek demo tutarı'),
                  trailing: Text(
                    '₺${cart.total.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: PawsyPalette.text(context),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _holder,
                textCapitalization: TextCapitalization.characters,
                onChanged: (_) => setState(() {}),
                validator: _required,
                decoration: _decoration(
                  english ? 'Cardholder name' : 'Kart üzerindeki ad',
                  Icons.person_outline,
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _number,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(16),
                  _CardNumberFormatter(),
                ],
                onChanged: (_) => setState(() {}),
                validator: (value) =>
                    (value?.replaceAll(RegExp(r'\D'), '').length ?? 0) == 16
                    ? null
                    : (english
                          ? 'Enter a 16-digit demo card number'
                          : '16 haneli demo kart numarası gir'),
                decoration: _decoration(
                  english ? 'Card number' : 'Kart numarası',
                  Icons.credit_card_outlined,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _expiry,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                        _ExpiryFormatter(),
                      ],
                      validator: (value) =>
                          RegExp(
                            r'^(0[1-9]|1[0-2])\/\d{2}$',
                          ).hasMatch(value ?? '')
                          ? null
                          : (english ? 'Use MM/YY' : 'AA/YY biçiminde gir'),
                      decoration: _decoration(
                        english ? 'Expiry (MM/YY)' : 'Son kullanma (AA/YY)',
                        Icons.calendar_month_outlined,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _cvv,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(4),
                      ],
                      validator: (value) => (value?.length ?? 0) >= 3
                          ? null
                          : (english ? 'Enter CVV' : 'CVV gir'),
                      decoration: _decoration('CVV', Icons.lock_outline),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: PawsyPalette.soft(context),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  english
                      ? 'Demo only. Card number, expiry and CVV are not saved or sent anywhere; only the last 4 digits are kept on this device.'
                      : 'Yalnızca demo amaçlıdır. Kart numarası, son kullanma tarihi ve CVV kaydedilmez veya gönderilmez; cihazda sadece son 4 hane saklanır.',
                  style: TextStyle(
                    color: PawsyPalette.muted(context),
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: _saving ? null : _submit,
                  icon: Icon(
                    widget.checkout
                        ? Icons.lock_open_rounded
                        : Icons.save_outlined,
                  ),
                  label: Text(
                    _saving
                        ? (english ? 'Saving…' : 'Kaydediliyor…')
                        : widget.checkout
                        ? (english
                              ? 'Complete demo order'
                              : 'Demo siparişi tamamla')
                        : (english ? 'Save card' : 'Kartı kaydet'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _required(String? value) => value == null || value.trim().isEmpty
      ? (AppSettingsScope.of(context).isEnglish
            ? 'Required field'
            : 'Bu alanı doldur')
      : null;

  InputDecoration _decoration(String label, IconData icon) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon),
    filled: true,
    fillColor: PawsyPalette.surface(context),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  );

  String _maskedNumber(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), '');
    final visible = digits.length > 4
        ? digits.substring(digits.length - 4)
        : digits;
    return '••••  ••••  ••••  $visible';
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final text = digits.length > 2
        ? '${digits.substring(0, 2)}/${digits.substring(2)}'
        : digits;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
