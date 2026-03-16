import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FormPage extends StatefulWidget {

  final Map? barang;

  const FormPage({super.key, this.barang});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final supabase = Supabase.instance.client;

  final namaController = TextEditingController();
  final tanggalController = TextEditingController();
  final jumlahController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.barang != null) {
      namaController.text = widget.barang!['nama'];
      tanggalController.text =
          widget.barang!['tanggal_masuk'];
      jumlahController.text =
          widget.barang!['jumlah'].toString();
    }
  }

  Future<void> simpanData() async {

    final jumlah = int.tryParse(jumlahController.text);

    if (jumlah == null) {
      Get.snackbar("Error", "Jumlah harus angka");
      return;
    }

    if (widget.barang == null) {

      await supabase.from('barang').insert({
        'nama': namaController.text,
        'tanggal_masuk': tanggalController.text,
        'jumlah': jumlah
      });

    } else {

      await supabase
          .from('barang')
          .update({
            'nama': namaController.text,
            'tanggal_masuk': tanggalController.text,
            'jumlah': jumlah
          })
          .eq('id', widget.barang!['id']);
    }

    Get.back();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.blue[50],

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
            widget.barang == null
                ? "Tambah Barang"
                : "Edit Barang"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Barang",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: tanggalController,
              decoration: const InputDecoration(
                labelText: "Tanggal Masuk",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Jumlah",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                onPressed: simpanData,
                child: const Text(
                  "Simpan Data",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}