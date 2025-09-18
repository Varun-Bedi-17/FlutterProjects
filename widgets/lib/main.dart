import 'package:flutter/material.dart';
import 'package:widgets/utils/custom_text_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Basics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          textTheme: const TextTheme(
              displayMedium: TextStyle(
                  fontSize: 25,
                  fontFamily: 'RubikDoodle',
                  fontStyle: FontStyle.italic))),
      home: const MyHomePage(title: 'Flutter Widgets'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();

}

class MyIntroPage extends StatefulWidget{
  const MyIntroPage({super.key});

  @override
  State<MyIntroPage> createState() => _SplittingScreenIntoWidgets();

}

class _MyHomePageState extends State<MyHomePage> {
  var arrNames = [
    "jhgf",
    "bhjb",
    "uiyt",
    "jhgf",
    "bhjb",
    "uiyt",
    "jhgf",
    "bhjb",
    "uiyt",
    "jhgf",
    "bhjb",
    "uiyt",
    "jhgf",
    "bhjb",
    "uiyt",
    "jhgf",
    "bhjb",
    "uiyt"
  ];

  var inputPass = TextEditingController();
  var passVisible = false;
  var currentDateTime = DateTime.now();
  var rangeSliderValues = const RangeValues(0, 100);

  @override
  Widget build(BuildContext context) {
    var rangeSliderLabels = RangeLabels(rangeSliderValues.start.toString(), rangeSliderValues.end.toString());
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Hello Flutter devs", // Can use single quotes('') also.
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.cyanAccent,
                    fontWeight: FontWeight.w300,
                    backgroundColor: Colors.grey),
              ),
              TextButton(
                child: const Text("Text button"),
                onPressed: () {
                  print("Button tap");
                },
                onLongPress: () {
                  print("Long press");
                },
              ),
              ElevatedButton(
                child: const Text("Elevated button"),
                onPressed: () {
                  print("Elevated Button tap");
                },
              ),
              OutlinedButton(
                child: const Text("Outlined button"),
                onPressed: () {
                  print("Outlined Button tap");
                },
              ),
              Image.asset("assets/images/img_1.png"),
              InkWell(
                onTap: () {
                  print("Container on tap");
                },
                onLongPress: () {
                  print("Container on long press");
                },
                onDoubleTap: () {
                  print("Container on double tap");
                },
                child: Container(
                  height: 400,
                  color: Colors.green,
                  child: Center(
                      child: InkWell(
                          child: const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Text("Tap"),
                          ),
                          onTap: () {
                            print("text on tap");
                          })),
                ),
              ),
              SizedBox(
                height: 300,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return Text(
                      arrNames[index],
                      style: const TextStyle(
                          fontSize: 20, backgroundColor: Colors.greenAccent),
                    );
                  },
                  itemCount: arrNames.length,
                  scrollDirection: Axis.vertical,
                ),
              ),
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15)),
                    border: Border.all(width: 2, color: Colors.redAccent),
                    boxShadow: const [
                      BoxShadow(
                          blurRadius: 10,
                          spreadRadius: 10,
                          color: Colors.lightGreen)
                    ]),
              ),
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 100,
                    color: Colors.cyanAccent,
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: 50,
                      height: 100,
                      color: Colors.grey,
                    ),
                  ),
                  Expanded(
                      flex: 1,
                      child: Container(
                        width: 50,
                        height: 100,
                        color: Colors.amber,
                      )),
                  Container(
                    margin: const EdgeInsets.all(11),
                    width: 50,
                    height: 100,
                    color: Colors.black54,
                  ),
                ],
              ),
              ListView.separated(
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.greenAccent,
                      backgroundImage: NetworkImage(
                          "https://buffer.com/cdn-cgi/image/w=1000,fit=contain,q=90,f=auto/library/content/images/size/w1200/2023/10/free-images.jpg"),
                      radius: 30,
                      child: Text("Image"),
                    ),
                    title: Text(arrNames[index]),
                    subtitle: const Text("Subtitle"),
                    trailing: const Icon(Icons.add),
                  );
                },
                itemCount: arrNames.length,
                separatorBuilder: (context, index) {
                  return const Divider(thickness: 1, height: 10);
                },
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                physics: const ScrollPhysics(),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("Hello World",
                    style: TextStyle(fontSize: 20, fontFamily: 'RubikDoodle')),
              ),
              Text("Custom text theme",
                  style: Theme.of(context).textTheme.displayMedium),
              Text("Custom text theme",
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(color: Colors.red)),
              Text("Custom text theme",
                  style: myTextStyle11(
                      textColor: Colors.lightGreenAccent,
                      fontWeight: FontWeight.bold)),
              Center(
                child: Card(
                  elevation: 15,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Custom text theme",
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium!
                            .copyWith(color: Colors.red)),
                  ),
                ),
              ),
              const Text(
                "User Input",
                style: TextStyle(fontSize: 20),
              ),
              const TextField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide:
                            BorderSide(color: Colors.blueAccent, width: 1)),
                    hintText: "Enter your email",
                    icon: Icon(Icons.email),
                    label: Text("Email"),
                    isCollapsed: true),
                keyboardType: TextInputType.emailAddress,
              ),
              TextField(
                controller: inputPass,
                decoration: InputDecoration(
                  enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(
                        color: Colors.blueAccent,
                        width: 1,
                      )),
                  focusedBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 1,
                      )),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: passVisible
                        ? const Icon(Icons.remove_red_eye)
                        : const Icon(Icons.remove_red_eye_outlined),
                    onPressed: () {
                      setState(() {
                        passVisible = !passVisible;
                      });
                      print(inputPass.text);
                    },
                  ),
                  hintText: "Enter your password",
                  helperText: "Helper password",
                  contentPadding: EdgeInsets.zero,
                ),
                obscureText: passVisible,
                obscuringCharacter: '*',
              ),
              Text("Current date and time : $currentDateTime"),
              ElevatedButton(
                  onPressed: () async {
                    var datePicked = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2030));
                    print(datePicked);
                  },
                  child: const Text("Show date picker")),
              ElevatedButton(
                  onPressed: () async {
                    var timePicked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                        initialEntryMode: TimePickerEntryMode.input);
                    print(timePicked);
                  },
                  child: const Text("Show date picker")),
              Container(
                width: 500,
                height: 300,
                child: Stack(
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      color: Colors.black,
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        width: 200,
                        height: 200,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: RichText(
                    text: const TextSpan(
                        style: TextStyle(color: Colors.grey),
                        children: [
                      TextSpan(
                          text: "It's ",
                          style: TextStyle(
                              fontSize: 20, fontStyle: FontStyle.italic)),
                      TextSpan(
                          text: "all ",
                          style: TextStyle(fontSize: 32, color: Colors.blue)),
                      TextSpan(
                          text: "about the day.",
                          style: TextStyle(fontSize: 20)),
                    ])),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(
                    maxWidth: double.infinity,
                    minWidth: 100,
                    maxHeight: 200,
                    minHeight: 100),
                child: const Text(
                  "Constrained Box",
                  style: TextStyle(fontSize: 24, color: Colors.black),
                ),
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MyIntroPage(),
                        )
                    );
                  },
                  child: const Text("Go to another page")
              ),
              RangeSlider(
                  values: rangeSliderValues,
                  onChanged: (newValue){
                    rangeSliderValues = newValue;
                    setState(() {

                    });

                  },
                min: 0,
                max: 100,
                labels: rangeSliderLabels,
                divisions: 10,
                activeColor: Colors.grey.shade700,
                inactiveColor: Colors.grey.shade300,
              ),
              Container(
                width: double.infinity,
                height: 100,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.cyan,
                      Colors.white
                    ],
                    begin: FractionalOffset(0.3, 1.0),
                    end: FractionalOffset(0.8, 0.0),
                    stops: [0.5, 1.0]
                  )
                ),
              )

            ],
          ),
        ));
  }
}

class _SplittingScreenIntoWidgets extends State<MyIntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("Intro"),
        ),
        body: const Column(
          children: [
            CircularHorizontalScroll(),
            ListTileView(),
            RoundedCornerContainer(),
            RoundedCornerContainer(width: 100, flex: 2),
          ],
        ));
  }
}

class CircularHorizontalScroll extends StatelessWidget {
  const CircularHorizontalScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        color: Colors.green,
        child: ListView.builder(
          itemBuilder: (context, index) => const Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(backgroundColor: Colors.white70, radius: 30),
          ),
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
}

class ListTileView extends StatelessWidget {
  const ListTileView({super.key});

  @override
  Widget build(BuildContext context) => Expanded(
        flex: 4,
        child: Container(
          color: Colors.blue,
          child: ListView.builder(
            itemBuilder: (context, index) => const ListTile(
                leading:
                    CircleAvatar(backgroundColor: Colors.white70, radius: 30),
                title: Text("Name"),
                subtitle: Text("sub"),
                trailing: Icon(Icons.delete_rounded)),
            itemCount: 10,
          ),
        ),
      );
}

class RoundedCornerContainer extends StatelessWidget {
  const RoundedCornerContainer({this.width = 150, this.flex = 1, super.key});

  final double width;
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        color: Colors.red,
        child: ListView.builder(
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10),
            child: Container(
              width: width,
              decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                  shape: BoxShape.rectangle),
            ),
          ),
          itemCount: 15,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
}
