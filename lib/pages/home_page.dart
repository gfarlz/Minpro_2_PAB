import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getBarang() async {
    final data = await supabase.from('barang').select();
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> deleteBarang(int id) async {
    await supabase.from('barang').delete().eq('id', id);
    setState(() {});
  }

  void tambahBarang() async {
    await Get.to(() => const FormPage());
    setState(() {});
  }

  void editBarang(Map barang) async {
    await Get.to(() => FormPage(barang: barang));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.blue[50],

      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Inventaris Asrama",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: FutureBuilder(
        future: getBarang(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;

          if (data.isEmpty) {
            return const Center(child: Text("Belum ada data barang"));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {

              final barang = data[index];

              return Container(
                margin: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.blue.shade200,
                    width: 2,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),

                child: ListTile(

                  leading: const CircleAvatar(
                    backgroundColor: Colors.yellow,
                    child: Icon(
                      Icons.inventory,
                      color: Colors.black,
                    ),
                  ),

                  title: Text(
                    barang['nama'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  subtitle: Text(
                    "Tanggal: ${barang['tanggal_masuk']}\nJumlah: ${barang['jumlah']}",
                  ),

                  isThreeLine: true,

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.blue,
                        ),
                        onPressed: () => editBarang(barang),
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        onPressed: () =>
                            deleteBarang(barang['id']),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.yellow,
        foregroundColor: Colors.black,
        onPressed: tambahBarang,
        icon: const Icon(Icons.add),
        label: const Text("Tambah Barang"),
      ),
    );
  }
}