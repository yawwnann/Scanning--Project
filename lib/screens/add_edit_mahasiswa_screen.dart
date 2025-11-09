import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/mahasiswa.dart';

class AddEditMahasiswaScreen extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const AddEditMahasiswaScreen({super.key, this.mahasiswa});

  @override
  State<AddEditMahasiswaScreen> createState() => _AddEditMahasiswaScreenState();
}

class _AddEditMahasiswaScreenState extends State<AddEditMahasiswaScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nimController;
  late TextEditingController _namaController;
  late TextEditingController _platController;
  late TextEditingController _jenisController;
  late TextEditingController _merkController;

  bool get isEditing => widget.mahasiswa != null;

  @override
  void initState() {
    super.initState();
    _nimController = TextEditingController(text: widget.mahasiswa?.nim ?? '');
    _namaController = TextEditingController(
      text: widget.mahasiswa?.namaLengkap ?? '',
    );
    _platController = TextEditingController(
      text: widget.mahasiswa?.nomorPlat ?? '',
    );
    _jenisController = TextEditingController(
      text: widget.mahasiswa?.jenisKendaraan ?? '',
    );
    _merkController = TextEditingController(
      text: widget.mahasiswa?.merkKendaraan ?? '',
    );
  }

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _platController.dispose();
    _jenisController.dispose();
    _merkController.dispose();
    super.dispose();
  }

  Future<void> _saveMahasiswa() async {
    if (_formKey.currentState!.validate()) {
      final mahasiswa = Mahasiswa(
        id: widget.mahasiswa?.id,
        nim: _nimController.text,
        namaLengkap: _namaController.text,
        nomorPlat: _platController.text,
        jenisKendaraan: _jenisController.text,
        merkKendaraan: _merkController.text,
      );

      if (isEditing) {
        await DatabaseHelper.instance.update(mahasiswa);
      } else {
        await DatabaseHelper.instance.create(mahasiswa);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing
                ? 'Data berhasil diperbarui'
                : 'Data berhasil ditambahkan',
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Simple App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: colorScheme.tertiary,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                isEditing ? 'Edit Data' : 'Tambah Data Baru',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              centerTitle: true,
            ),
          ),

          // Form Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section: Data Pribadi
                    _buildSectionHeader(
                      context: context,
                      icon: Icons.person,
                      title: 'Data Pribadi',
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 16),

                    _buildModernTextField(
                      controller: _nimController,
                      label: 'NIM',
                      hint: 'Masukkan NIM mahasiswa',
                      icon: Icons.badge,
                      colorScheme: colorScheme,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'NIM tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    _buildModernTextField(
                      controller: _namaController,
                      label: 'Nama Lengkap',
                      hint: 'Masukkan nama lengkap',
                      icon: Icons.person_outline,
                      colorScheme: colorScheme,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama tidak boleh kosong';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 32),

                    // Section: Data Kendaraan
                    _buildSectionHeader(
                      context: context,
                      icon: Icons.directions_car,
                      title: 'Data Kendaraan',
                      color: colorScheme.secondary,
                    ),
                    const SizedBox(height: 16),

                    _buildModernTextField(
                      controller: _jenisController,
                      label: 'Jenis Kendaraan',
                      hint: 'Contoh: Motor, Mobil',
                      icon: Icons.two_wheeler,
                      colorScheme: colorScheme,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Jenis kendaraan tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    _buildModernTextField(
                      controller: _merkController,
                      label: 'Merk Kendaraan',
                      hint: 'Contoh: Honda, Toyota',
                      icon: Icons.branding_watermark,
                      colorScheme: colorScheme,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Merk kendaraan tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    _buildModernTextField(
                      controller: _platController,
                      label: 'Nomor Plat',
                      hint: 'Contoh: B 1234 XYZ',
                      icon: Icons.confirmation_number,
                      colorScheme: colorScheme,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor plat tidak boleh kosong';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 32),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton.icon(
                        onPressed: _saveMahasiswa,
                        icon: Icon(isEditing ? Icons.save : Icons.add),
                        label: Text(
                          isEditing ? 'Simpan Perubahan' : 'Tambah Data',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required ColorScheme colorScheme,
    required String? Function(String?) validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400]),
          prefixIcon: Icon(icon, color: colorScheme.primary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: colorScheme.primary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          labelStyle: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
        validator: validator,
      ),
    );
  }
}
