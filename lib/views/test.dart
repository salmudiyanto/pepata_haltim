import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sliding_box/flutter_sliding_box.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/widgets/materialList.dart';

void main() {
  runApp(const SlidingBoxExampleApp());
}

class SlidingBoxExampleApp extends StatelessWidget {
  const SlidingBoxExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Sliding Box - Example App",
      home: SlidingBoxExamplePage(),
    );
  }
}

class SlidingBoxExamplePage extends StatefulWidget {
  const SlidingBoxExamplePage({super.key});

  @override
  State<SlidingBoxExamplePage> createState() => _SlidingBoxExamplePageState();
}

class _SlidingBoxExamplePageState extends State<SlidingBoxExamplePage> {
  @override
  Widget build(BuildContext context) {
    // SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    //     statusBarColor: Colors.transparent,
    //     statusBarIconBrightness: Brightness.light));
    // //

    final BorderRadius _borderRadius = const BorderRadius.only(
      topLeft: Radius.circular(25),
      topRight: Radius.circular(25),
    );

    SnakeBarBehaviour snakeBarStyle = SnakeBarBehaviour.floating;
    EdgeInsets padding = const EdgeInsets.all(12);

    int _selectedItemPosition = 1;
    SnakeShape snakeShape = SnakeShape.circle;

    bool showSelectedLabels = false;
    bool showUnselectedLabels = false;

    Color selectedColor = Colors.black;
    Color unselectedColor = Colors.blueGrey;

    Gradient selectedGradient =
        const LinearGradient(colors: [Colors.red, Colors.amber]);
    Gradient unselectedGradient =
        const LinearGradient(colors: [Colors.red, Colors.blueGrey]);
    int _selectedIndex = 0;

    void changeTab(int index) {
      setState(() {
        _selectedIndex = index;
      });
    }

    Color? containerColor;
    List<Color> containerColors = [
      const Color(0xFFFDE1D7),
      const Color(0xFFE4EDF5),
      const Color(0xFFE7EEED),
      const Color(0xFFF4E4CE),
    ];

    ShapeBorder? bottomBarShape = const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(25)),
    );

    void _onPageChanged(int page) {
      containerColor = containerColors[page];
      switch (page) {
        case 0:
          setState(() {
            snakeBarStyle = SnakeBarBehaviour.floating;
            snakeShape = SnakeShape.circle;
            padding = const EdgeInsets.all(12);
            bottomBarShape =
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(25));
            showSelectedLabels = false;
            showUnselectedLabels = false;
          });
          break;
        case 1:
          setState(() {
            snakeBarStyle = SnakeBarBehaviour.pinned;
            snakeShape = SnakeShape.circle;
            padding = EdgeInsets.zero;
            bottomBarShape =
                RoundedRectangleBorder(borderRadius: _borderRadius);
            showSelectedLabels = false;
            showUnselectedLabels = false;
          });
          break;

        case 2:
          setState(() {
            snakeBarStyle = SnakeBarBehaviour.pinned;
            snakeShape = SnakeShape.rectangle;
            padding = EdgeInsets.zero;
            bottomBarShape =
                BeveledRectangleBorder(borderRadius: _borderRadius);
            showSelectedLabels = true;
            showUnselectedLabels = true;
          });
          break;
        case 3:
          setState(() {
            snakeBarStyle = SnakeBarBehaviour.pinned;
            snakeShape = SnakeShape.indicator;
            padding = EdgeInsets.zero;
            bottomBarShape = null;
            showSelectedLabels = false;
            showUnselectedLabels = false;
          });
          break;
      }
    }

    late DateTime now;
    late String formattedDate;
    @override
    void initState() {
      // TODO: implement initState
      super.initState();

      now = DateTime.now();
      formattedDate = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);
    }

    double maxHeightBox = MediaQuery.of(context).size.height;
    double minHeightBox = MediaQuery.of(context).size.height * 0.4;
    //
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      bottomNavigationBar: SnakeNavigationBar.color(
        backgroundColor: AppConstants.grayColor,
        behaviour: SnakeBarBehaviour.floating,
        snakeShape: SnakeShape.circle,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.all(1),
        snakeViewColor: AppConstants.primaryColor,
        selectedItemColor: AppConstants.secondColor,
        unselectedItemColor: AppConstants.whiteColor,
        showUnselectedLabels: true,
        showSelectedLabels: false,
        currentIndex: _selectedItemPosition,
        onTap: (index) => setState(() => _selectedItemPosition = index),
        items: const [
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.pencilSquare), label: 'Pengajuan'),
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.homeUser), label: 'Menu'),
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.circleUser), label: 'Profile'),
        ],
      ),
      body: Center(
          child: SlidingBox(
        maxHeight: maxHeightBox,
        minHeight: minHeightBox,
        color: Colors.white,
        style: BoxStyle.shadow,
        draggableIconBackColor: Colors.transparent,
        body: _body(),
      )),
    );
  }

  _body() {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: 100,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(
            width: 1,
            color: Colors.black.withAlpha(30),
          ))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MaterialShareIconButton(
                icon: const Icon(Icons.share_outlined, size: 27),
                text: const Text("Share"),
                onPressed: () {},
              ),
              MaterialShareIconButton(
                icon: const Icon(Icons.link_outlined, size: 27),
                text: const Text("Copy link"),
                onPressed: () {},
              ),
              MaterialShareIconButton(
                icon: const Icon(CupertinoIcons.mail, size: 27),
                text: const Text("Send mail"),
                onPressed: () {},
              ),
              MaterialShareIconButton(
                icon: const Icon(Icons.sms_outlined, size: 27),
                text: const Text("Send SMS"),
                onPressed: () {},
              ),
            ],
          ),
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
        MaterialListItem(
          title: const Text(
            "User Name",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          description: Text(
            "User FullName",
            style: TextStyle(
              color: Colors.black.withAlpha(120),
              fontSize: 13,
            ),
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}

class MaterialShareIconButton extends StatelessWidget {
  final Widget icon;
  final Widget text;
  final VoidCallback onPressed;

  const MaterialShareIconButton({
    super.key,
    required this.icon,
    required this.text,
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
            color: Colors.black.withAlpha(20),
            borderRadius: const BorderRadius.all(Radius.circular(25)),
          ),
          child: MaterialButton(
            padding: const EdgeInsets.fromLTRB(5, 5, 5, 5),
            height: 75,
            splashColor: Colors.black.withAlpha(30),
            highlightColor: Colors.black.withAlpha(30),
            onPressed: onPressed,
            child: icon,
          ),
        ),
        text,
      ],
    );
  }
}
