import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/barang_model.dart';

class SupabaseService {
  final supabase = Supabase.instance.client;

  Future<List<Barang>> getBarang() async {
    final data = await supabase.from('barang').select();
    return data.map((e) => Barang.fromJson(e)).toList();
  }

  Future insertBarang(Barang barang) async {
    await supabase.from('barang').insert(barang.toJson());
  }

  Future updateBarang(Barang barang) async {
    await supabase
        .from('barang')
        .update(barang.toJson())
        .eq('id', barang.id!);
  }

  Future deleteBarang(int id) async {
    await supabase.from('barang').delete().eq('id', id);
  }
}