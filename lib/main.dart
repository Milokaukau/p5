import 'package:flutter/material.dart';
import 'package:practical5/cart_provider.dart';
import 'package:practical5/item.dart';
import 'package:provider/provider.dart';
import 'cart.dart';

final List<Item> catalog = [
  Item(1, 'aero 2'),
  Item(2, 'W'),
  Item(3, 'O'),
  Item(4, 'R'),
  Item(5, 'D'),
  Item(6, 'Control A Control C'),
  Item(7, 'ten do ten do ten do two'),
  Item(8, 'are you writing your answer?'),
  Item(9, 'pase it'),
  Item(10, 'Trousers'),
  Item(11, 'Sleepwear'),
  Item(12, 'Accessories'),
];
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (content) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Class are you with me'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [IconButton(
            onPressed: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => CartPage()));
            },
            icon: Icon(Icons.shopping_cart))
        ],
      ),
      body: Center(
        child: ListView.separated(
          padding: EdgeInsets.all(8),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          itemBuilder: (BuildContext context, int index) {
            return CartItem(index: index);
          },
          separatorBuilder: (BuildContext context, int index) => Divider(),
          itemCount: catalog.length,
        ),
      ),
    );
  }
}

class CartItem extends StatelessWidget {
  final int index;
  const CartItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var item = catalog[index];
    return Row(
      children: [
        Text('$item'),
        Expanded(child: SizedBox()),
        Consumer<CartProvider>(
          builder: (context, cart, child) {
            return TextButton(
              onPressed: () {
                cart.add(item);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('$item added to cart')));
              },
              child: Text('Add'),
            );
          },
        ),
      ],
    );
  }
}
