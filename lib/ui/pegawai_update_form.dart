import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import '../service/pegawai_service.dart';
import 'pegawai_detail.dart';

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

  Future<Pegawai> getData() async {
    Pegawai data =
        await PegawaiService().getById(widget.pegawai.id.toString());
    if (mounted) {
      setState(() {
        _nipCtrl.text = data.nip;
        _namaCtrl.text = data.nama;
        _tglLahirCtrl.text = data.tanggalLahir;
        _teleponCtrl.text = data.nomorTelepon;
        _emailCtrl.text = data.email;
        _passwordCtrl.text = data.password;
      });
    }
    return data;
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Pegawai")),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _field("NIP", _nipCtrl),
              _field("Nama", _namaCtrl),
              _field("Tanggal Lahir (YYYY-MM-DD)", _tglLahirCtrl),
              _field("Nomor Telepon", _teleponCtrl,
                  keyboard: TextInputType.phone),
              _field("Email", _emailCtrl, keyboard: TextInputType.emailAddress),
              _field("Password", _passwordCtrl, obscure: true),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl,
      {bool obscure = false, TextInputType? keyboard}) {
    return TextField(
      decoration: InputDecoration(labelText: label),
      controller: ctrl,
      obscureText: obscure,
      keyboardType: keyboard,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () async {
        Pegawai pegawai = Pegawai(
          nip: _nipCtrl.text,
          nama: _namaCtrl.text,
          tanggalLahir: _tglLahirCtrl.text,
          nomorTelepon: _teleponCtrl.text,
          email: _emailCtrl.text,
          password: _passwordCtrl.text,
        );
        String id = widget.pegawai.id.toString();
        await PegawaiService().ubah(pegawai, id).then((value) {
          if (!mounted) return;
          Navigator.pop(context);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => PegawaiDetail(pegawai: value)),
          );
        });
      },
      child: const Text("Simpan Perubahan"),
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
