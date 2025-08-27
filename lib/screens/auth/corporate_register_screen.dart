import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'sms_verification_screen.dart';

class CorporateRegisterScreen extends StatefulWidget {
  const CorporateRegisterScreen({super.key});

  @override
  State<CorporateRegisterScreen> createState() => _CorporateRegisterScreenState();
}

class _CorporateRegisterScreenState extends State<CorporateRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _companyNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _taxOfficeController = TextEditingController();
  final _taxNumberController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _carBrandController = TextEditingController();
  final _carModelController = TextEditingController();
  final _plateController = TextEditingController();
  
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _kvkkAccepted = false;
  bool _marketingAccepted = false;
  bool _isEInvoiceEligible = false;
  String _selectedCity = 'İstanbul';
  
  final List<String> _cities = [
    'Adana', 'Adıyaman', 'Afyonkarahisar', 'Ağrı', 'Aksaray', 'Amasya', 'Ankara', 'Antalya',
    'Ardahan', 'Artvin', 'Aydın', 'Balıkesir', 'Bartın', 'Batman', 'Bayburt', 'Bilecik',
    'Bingöl', 'Bitlis', 'Bolu', 'Burdur', 'Bursa', 'Çanakkale', 'Çankırı', 'Çorum',
    'Denizli', 'Diyarbakır', 'Düzce', 'Edirne', 'Elazığ', 'Erzincan', 'Erzurum', 'Eskişehir',
    'Gaziantep', 'Giresun', 'Gümüşhane', 'Hakkâri', 'Hatay', 'Iğdır', 'Isparta', 'İstanbul',
    'İzmir', 'Kahramanmaraş', 'Karabük', 'Karaman', 'Kars', 'Kastamonu', 'Kayseri', 'Kırıkkale',
    'Kırklareli', 'Kırşehir', 'Kilis', 'Kocaeli', 'Konya', 'Kütahya', 'Malatya', 'Manisa',
    'Mardin', 'Mersin', 'Muğla', 'Muş', 'Nevşehir', 'Niğde', 'Ordu', 'Osmaniye',
    'Rize', 'Sakarya', 'Samsun', 'Siirt', 'Sinop', 'Sivas', 'Şanlıurfa', 'Şırnak',
    'Tekirdağ', 'Tokat', 'Trabzon', 'Tunceli', 'Uşak', 'Van', 'Yalova', 'Yozgat', 'Zonguldak'
  ];

  @override
  void dispose() {
    _companyNameController.dispose();
    _addressController.dispose();
    _taxOfficeController.dispose();
    _taxNumberController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _carBrandController.dispose();
    _carModelController.dispose();
    _plateController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (!_kvkkAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('KVKK metnini kabul etmelisiniz')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simüle edilmiş kayıt işlemi
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // SMS doğrulama ekranına git
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SmsVerificationScreen(
            phoneNumber: _phoneController.text,
            userType: 'corporate',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kurumsal Kayıt'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Şirket Bilgileri',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 20),
              // Şirket ünvanı
              TextFormField(
                controller: _companyNameController,
                decoration: InputDecoration(
                  labelText: 'Şirket Ünvanı',
                  prefixIcon: const Icon(Icons.business),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Şirket ünvanı gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Adres
              TextFormField(
                controller: _addressController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Şirket Adresi',
                  prefixIcon: const Icon(Icons.location_on),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Şirket adresi gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // İl seçimi
              DropdownButtonFormField<String>(
                value: _selectedCity,
                decoration: InputDecoration(
                  labelText: 'İl',
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                items: _cities.map((city) {
                  return DropdownMenuItem(value: city, child: Text(city));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCity = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              // Vergi dairesi
              TextFormField(
                controller: _taxOfficeController,
                decoration: InputDecoration(
                  labelText: 'Vergi Dairesi',
                  prefixIcon: const Icon(Icons.account_balance),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Vergi dairesi gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Vergi numarası
              TextFormField(
                controller: _taxNumberController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration: InputDecoration(
                  labelText: 'Vergi Numarası',
                  prefixIcon: const Icon(Icons.receipt),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Vergi numarası gerekli';
                  if (value.length != 10) return 'Vergi numarası 10 haneli olmalı';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // E-fatura mükellefi
              CheckboxListTile(
                value: _isEInvoiceEligible,
                onChanged: (value) {
                  setState(() {
                    _isEInvoiceEligible = value!;
                  });
                },
                title: const Text('E-fatura mükellefi'),
                subtitle: const Text('Şirketiniz e-fatura mükellefi ise işaretleyin'),
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: const Color(0xFF2E7D32),
              ),
              const SizedBox(height: 16),
              // Telefon
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(11),
                ],
                decoration: InputDecoration(
                  labelText: 'Telefon Numarası',
                  hintText: '05XXXXXXXXX',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Telefon numarası gerekli';
                  if (value.length != 11 || !value.startsWith('05')) {
                    return 'Geçerli bir telefon numarası girin';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Araç Bilgileri',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 20),
              // Araç markası
              TextFormField(
                controller: _carBrandController,
                decoration: InputDecoration(
                  labelText: 'Araç Markası',
                  hintText: 'Tesla, BMW, Mercedes vb.',
                  prefixIcon: const Icon(Icons.directions_car),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Araç markası gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Araç modeli
              TextFormField(
                controller: _carModelController,
                decoration: InputDecoration(
                  labelText: 'Araç Modeli',
                  hintText: 'Model 3, i3, EQC vb.',
                  prefixIcon: const Icon(Icons.car_rental),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Araç modeli gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Plaka
              TextFormField(
                controller: _plateController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  labelText: 'Plaka',
                  hintText: '34ABC123',
                  prefixIcon: const Icon(Icons.confirmation_number),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Plaka gerekli';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Güvenlik',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 20),
              // Şifre
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Şifre',
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Şifre gerekli';
                  if (value.length < 6) return 'Şifre en az 6 karakter olmalı';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Şifre tekrar
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirmPassword,
                decoration: InputDecoration(
                  labelText: 'Şifre Tekrar',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirmPassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF2E7D32)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Şifre tekrarı gerekli';
                  if (value != _passwordController.text) return 'Şifreler eşleşmiyor';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              // KVKK ve pazarlama izinleri
              CheckboxListTile(
                value: _kvkkAccepted,
                onChanged: (value) {
                  setState(() {
                    _kvkkAccepted = value!;
                  });
                },
                title: const Text('KVKK metnini okudum ve kabul ediyorum'),
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: const Color(0xFF2E7D32),
              ),
              CheckboxListTile(
                value: _marketingAccepted,
                onChanged: (value) {
                  setState(() {
                    _marketingAccepted = value!;
                  });
                },
                title: const Text('Pazarlama iletişimi almayı kabul ediyorum'),
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: const Color(0xFF2E7D32),
              ),
              const SizedBox(height: 30),
              // Kayıt ol butonu
              ElevatedButton(
                onPressed: _isLoading ? null : _register,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Kayıt Ol',
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
