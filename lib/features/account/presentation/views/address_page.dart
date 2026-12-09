import 'package:flutter/material.dart';

import '../../../../app/app_settings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/presentation/viewmodels/cart_view_model.dart';
import '../viewmodels/account_view_model.dart';
import 'card_page.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({
    super.key,
    required this.accountViewModel,
    this.cartViewModel,
    this.checkout = false,
  });

  final AccountViewModel accountViewModel;
  final CartViewModel? cartViewModel;
  final bool checkout;

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _city;
  late final TextEditingController _district;
  late final TextEditingController _address;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final profile = widget.accountViewModel.profile;
    _name = TextEditingController(text: profile.name);
    _phone = TextEditingController(text: profile.phone);
    _city = TextEditingController(text: profile.city);
    _district = TextEditingController(text: profile.district);
    _address = TextEditingController(text: profile.address);
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _city.dispose();
    _district.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await widget.accountViewModel.saveAddress(
        name: _name.text,
        phone: _phone.text,
        city: _city.text,
        district: _district.text,
        address: _address.text,
      );
      if (!mounted) return;
      if (widget.checkout) {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => CardPage(
              accountViewModel: widget.accountViewModel,
              cartViewModel: widget.cartViewModel,
              checkout: true,
            ),
          ),
        );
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
    final title = widget.checkout
        ? (english ? 'Confirm address' : 'Teslimat adresi')
        : (english ? 'Delivery address' : 'Adres bilgilerim');
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            children: [
              _IntroCard(
                icon: Icons.location_on_outlined,
                title: widget.checkout
                    ? (english
                          ? 'Where should we deliver?'
                          : 'Nereye teslim edelim?')
                    : (english
                          ? 'Keep your address up to date'
                          : 'Adresini güncel tut'),
                subtitle: english
                    ? 'This information stays on this device for the demo.'
                    : 'Bu bilgiler demo kapsamında bu cihazda saklanır.',
              ),
              const SizedBox(height: 22),
              _field(
                _name,
                english ? 'Full name' : 'Ad soyad',
                Icons.person_outline,
              ),
              _field(
                _phone,
                english ? 'Phone number' : 'Telefon',
                Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              Row(
                children: [
                  Expanded(
                    child: _field(
                      _city,
                      english ? 'City' : 'İl',
                      Icons.map_outlined,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _field(
                      _district,
                      english ? 'District' : 'İlçe',
                      Icons.place_outlined,
                    ),
                  ),
                ],
              ),
              _field(
                _address,
                english
                    ? 'Street, building, apartment, details'
                    : 'Mahalle, cadde, bina, daire ve adres tarifi',
                Icons.home_outlined,
                maxLines: 4,
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: Icon(
                    widget.checkout
                        ? Icons.arrow_forward_rounded
                        : Icons.save_outlined,
                  ),
                  label: Text(
                    _saving
                        ? (english ? 'Saving…' : 'Kaydediliyor…')
                        : widget.checkout
                        ? (english
                              ? 'Confirm and continue to payment'
                              : 'Adresi onayla ve ödemeye geç')
                        : (english ? 'Save address' : 'Adresi kaydet'),
                  ),
                ),
              ),
              if (widget.checkout) ...[
                const SizedBox(height: 12),
                Text(
                  english
                      ? 'Checkout is a simulation. No shipment will be created.'
                      : 'Bu bir alışveriş simülasyonudur; gerçek gönderi oluşturulmaz.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: PawsyPalette.muted(context),
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    int maxLines = 1,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textCapitalization: TextCapitalization.sentences,
      validator: (value) => value == null || value.trim().isEmpty
          ? (AppSettingsScope.of(context).isEnglish
                ? 'Required field'
                : 'Bu alanı doldur')
          : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: PawsyPalette.surface(context),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}

class _IntroCard extends StatelessWidget {
  const _IntroCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: PawsyPalette.soft(context),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        Icon(icon, color: PawsyPalette.accent(context), size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: PawsyPalette.text(context),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: PawsyPalette.muted(context),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
