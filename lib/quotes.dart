import 'package:flutter/material.dart';

class Quotes extends StatefulWidget {
  const Quotes({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuotesState();
  }
}

class _QuotesState extends State<Quotes> {
  @override
  Widget build(BuildContext context) {
    Widget content = Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/wooden_background.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 48),
              child: Text('Quotes',style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 32
              ),),
            ),
            const SizedBox(height: 30,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(onPressed: (){}, child: Text('Business')),
                    const SizedBox(width: 10,),
                    ElevatedButton(onPressed: (){}, child: Text('Amazing')),
                    const SizedBox(width: 10,),
                    ElevatedButton(onPressed: (){}, child: Text('Fitness')),
                    const SizedBox(width: 10,),
                    ElevatedButton(onPressed: (){}, child: Text('Happiness')),
                    const SizedBox(width: 10,),
                    ElevatedButton(onPressed: (){}, child: Text('Love')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withValues(alpha: 0.4)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('very loooooong',textAlign: TextAlign.center, style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold
                    ),),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
    return Scaffold(
      body: content,
      backgroundColor: Colors.transparent,
    );
  }
}
