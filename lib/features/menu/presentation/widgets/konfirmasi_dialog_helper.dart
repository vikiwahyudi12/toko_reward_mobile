import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../hadiah_cubit/hadiah_cubit.dart';

class GagalTerimaDialog extends StatefulWidget {
  final int tthId;

  const GagalTerimaDialog({super.key, required this.tthId});

  @override
  State<GagalTerimaDialog> createState() => _GagalTerimaDialogState();
}

class _GagalTerimaDialogState extends State<GagalTerimaDialog> {
  final List<String> _alasanList = ["Toko Tutup", "Pemilik Toko Tidak ada"];
  String? _alasanTerpilih;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Gagal Terima TTH', textAlign: TextAlign.center),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      content: DropdownButtonFormField<String>(
        value: _alasanTerpilih,
        hint: Text('Pilih Alasan'),
        items: _alasanList.map((alasan) {
          return DropdownMenuItem(value: alasan, child: Text(alasan));
        }).toList(),
        onChanged: (value) {
          setState(() {
            _alasanTerpilih = value;
          });
        },
        validator: (value) => value == null ? 'Alasan harus dipilih' : null,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          child: Text('BATAL'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        ElevatedButton(
          child: Text('SIMPAN'),
          onPressed: _alasanTerpilih == null
              ? null
              : () {
                  context.read<HadiahCubit>().konfirmasiHadiah(
                        tthId: widget.tthId,
                        status: false,
                        reason: _alasanTerpilih,
                      );
                  Navigator.of(context).pop();
                },
        ),
      ],
    );
  }
}

void showTerimaDialog(BuildContext context, int tthId) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('Sudah Terima TTH', textAlign: TextAlign.center),
      content: Text('Yakin ingin menyimpan sudah terima TTH?',
          textAlign: TextAlign.center),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          child: Text('BATAL'),
          onPressed: () => Navigator.of(dialogContext).pop(),
        ),
        ElevatedButton(
          child: Text('YA, SIMPAN'),
          onPressed: () {
            context.read<HadiahCubit>().konfirmasiHadiah(
                  tthId: tthId,
                  status: true,
                );
            Navigator.of(dialogContext).pop();
          },
        ),
      ],
    ),
  );
}

void showAksiPilihanDialog(BuildContext context, int tthId) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('Pilih Aksi'),
      content: Text('Apa yang ingin Anda lakukan untuk dokumen ini?'),
      actions: [
        TextButton(
          child: Text('Tolak Hadiah'),
          onPressed: () {
            Navigator.of(dialogContext).pop();

            showDialog(
                context: context,
                builder: (_) => GagalTerimaDialog(tthId: tthId));
          },
        ),
        ElevatedButton(
          child: Text('Terima Hadiah'),
          onPressed: () {
            Navigator.of(dialogContext).pop();

            showTerimaDialog(context, tthId);
          },
        ),
      ],
    ),
  );
}
