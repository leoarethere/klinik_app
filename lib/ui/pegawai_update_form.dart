import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import '../service/pegawai_service.dart';
import '../ui/widgets/animations.dart';
import '../theme/app_theme.dart';

class PegawaiUpdateForm extends StatefulWidget {
  final Pegawai pegawai;

  const PegawaiUpdateForm({super.key, required this.pegawai});

  @override
  State<PegawaiUpdateForm> createState() => _PegawaiUpdateFormState();
}

class _PegawaiUpdateFormState extends State<PegawaiUpdateForm> {
  final _formKey = GlobalKey<FormState>();

  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tglLahirCtrl = TextEditingController();
  final _teleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _tglLahirCtrl.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // Isi form langsung dari data yang sudah ada (tanpa request GET ulang).
    final data = widget.pegawai;
    _nipCtrl.text = data.nip;
    _namaCtrl.text = data.nama;
    _tglLahirCtrl.text = data.tanggalLahir;
    _teleponCtrl.text = data.nomorTelepon;
    _emailCtrl.text = data.email;
    _passwordCtrl.text = data.password;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppGradientAppBar("Ubah Pegawai"),
      body: FadeInContent(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.edit,
                  size: 64,
                  color: AppColors.pegawai,
                ),
                const SizedBox(height: 24),
                const Text(
                  "Ubah Data Pegawai",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  "Perbarui data pegawai berikut",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                _buildField("NIP", _nipCtrl, null, false),
                const SizedBox(height: 16),
                _buildField("Nama", _namaCtrl, null, false),
                const SizedBox(height: 16),
                _buildTanggalLahirField(),
                const SizedBox(height: 16),
                _buildField("Nomor Telepon", _teleponCtrl, TextInputType.phone, false),
                const SizedBox(height: 16),
                _buildField("Email", _emailCtrl, TextInputType.emailAddress, false),
                const SizedBox(height: 16),
                _buildField("Password", _passwordCtrl, null, true),
                const SizedBox(height: 32),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl, TextInputType? keyboard, bool obscure) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: "Masukkan $label",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            filled: true,
            fillColor: AppColors.surface,
          ),
          controller: ctrl,
          keyboardType: keyboard,
          obscureText: obscure,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return '$label tidak boleh kosong';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildTanggalLahirField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tanggal Lahir",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: InputDecoration(
            hintText: "Pilih tanggal lahir",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
            filled: true,
            fillColor: AppColors.surface,
          ),
          controller: _tglLahirCtrl,
          readOnly: true,
          onTap: () => _pickDate(context),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Tanggal Lahir tidak boleh kosong';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _tombolSimpan() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () async {
          if (!_formKey.currentState!.validate()) {
            return;
          }

          Pegawai pegawai = Pegawai(
            nip: _nipCtrl.text,
            nama: _namaCtrl.text,
            tanggalLahir: _tglLahirCtrl.text,
            nomorTelepon: _teleponCtrl.text,
            email: _emailCtrl.text,
            password: _passwordCtrl.text,
          );
          String id = widget.pegawai.id.toString();
          try {
            final value = await PegawaiService().ubah(pegawai, id);
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.white),
                    SizedBox(width: 8),
                    Text("Pegawai berhasil diubah"),
                  ],
                ),
                backgroundColor: AppColors.success,
                duration: Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            );
            // Kembalikan data terbaru ke halaman detail.
            Navigator.pop(context, value);
          } catch (e) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Gagal mengubah data: $e"),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Simpan Perubahan",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nipCtrl.dispose();
    _namaCtrl.dispose();
    _tglLahirCtrl.dispose();
    _teleponCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }
}

