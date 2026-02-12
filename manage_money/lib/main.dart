import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {من برای درس اصول و تکنیک ها در علم داده در مقطع ارشد مهندسی کامپیوتر گرایش دیتا ساینس تکلیفی دارم که تایتلش عملا میشه : Id extraction using DNN حالا صورت سوالی که دکتر گفته با جزییات چیه:
دیتاست کارت ملی ایرانی بسازیم و شماره ملی فرد رو از داخلش در بیاریم .با cnn که cnn train بشه.
کدو در میاریم با pythorch python و cnn میزنیم ولی مهم و چلش اصلی ساخت دیتاست هست.
دیتا ستی در حد کفایت که بتونه train کنه.
مثلا با 6 یا 7 تا کارت ملی عکس های متفاوت بگیریم و بسازیم که دیتا زیاد بشه.
عکسا مهمه که چجور دیتا ست بسازیم و مثلا عکس با زاویه کج کنتراست کم و زیاد و غیره یه عکس روشن یکی تاریک یه کارت ملی کج یکی راست.ولی حجم زیادی از عکس و کارت ملی ها باید باشه.

خب ببین اینا صورت سوال بود که استاد گفت اول بچه ها میگن dnn ولی استاد گفت با cnn اینکارو بکنیم.
فرقشون چیه؟
دوم من 7 تا کارت ملی دارشتم و عکس هایی ساختم برای هر کدوم سه تا یکم یکیش روشن تر یکم یکیش تاریک تر.
پس الان 21 عکس دارم که کارت ملی وسطه و زیرش یه بگراند سفید که شامل 7 تا کارت ملی هست.
کیفیت عکسا از 2500 هست تا 1250 پیکسل 
ببین الان نه کد میخوام نه چیزی اول نقشه راه رو کامل برام توضیح بده باید چیکار کنیم و بعدشم راجب cnn dnn بگو کدومش استفاده کنم و تفاوتش و لایبرری ها.
و اینکه چه کنم نمره پرفکت بگیرم.

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
