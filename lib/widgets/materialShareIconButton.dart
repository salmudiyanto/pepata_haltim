import 'package:flutter/material.dart';

class MaterialShareIconButton extends StatelessWidget {
  final Widget isi;
  final Widget judul;
  final Color warna;
  final VoidCallback onPressed;

  const MaterialShareIconButton({
    super.key,
    required this.isi,
    required this.warna,
    required this.judul,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          margin: const EdgeInsets.only(bottom: 8),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: warna,
            borderRadius: const BorderRadius.all(Radius.circular(15)),
          ),
          child: MaterialButton(
            padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
            height: 75,
            splashColor: Colors.black.withAlpha(30),
            highlightColor: Colors.black.withAlpha(30),
            onPressed: onPressed,
            child: isi,
          ),
        ),
        judul,
      ],
    );
  }
}
