import 'package:flutter/material.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      {'img': 'assets/images/1.jpg', 'text':'Reduce, Reutiliza, Recicla'},
      {'img': 'assets/images/2.jpg', 'text':'Protejamos nuestras Áreas Protegidas'},
      {'img': 'assets/images/3.jpg', 'text':'Únete como voluntario'}
    ];
    return SizedBox(
      height: 200,
      child: PageView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          return Stack(children: [
            Positioned.fill(child: Image.asset(items[i]['img']!, fit: BoxFit.cover)),
            Positioned(bottom: 16, left: 16, right: 16, child: Container(
              color: Colors.black54, padding: const EdgeInsets.all(8),
              child: Text(items[i]['text']!, style: const TextStyle(color: Colors.white, fontSize: 16)),
            ))
          ]);
        },
      ),
    );
  }
}
