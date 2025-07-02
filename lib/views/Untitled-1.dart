import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sliding_box/flutter_sliding_box.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pepata_haltim/const.dart';
// import 'package:pepata_haltim/customIcon.dart';
import 'package:intl/intl.dart';
import 'package:pepata_haltim/models/taskModel.dart';
import 'package:pepata_haltim/widgets/cardWidget.dart';

class HomePageSceen extends StatefulWidget {
  const HomePageSceen({super.key});

  @override
  State<HomePageSceen> createState() => _HomePageSceenState();
}

class _HomePageSceenState extends State<HomePageSceen> {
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

  late DateTime now;
  late String formattedDate;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    now = DateTime.now();
    formattedDate = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);
  }

  final newList = listTask.where((element) => !element.isDone).toList();
  Map<String, List> _elements = {
    'Team A': ['Klay Lewis', 'Ehsan Woodard', 'River Bains'],
    'Team B': ['Toyah Downs', 'Tyla Kane'],
  };

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    final List<Widget> _screens = [
      utamaScreen(screenSize),
      utamaScreen(screenSize),
      utamaScreen(screenSize),
    ];
    return SafeArea(
      child: Scaffold(
        body: _screens[_selectedItemPosition],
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
                icon: FaIcon(FontAwesomeIcons.pencilSquare),
                label: 'Pengajuan'),
            BottomNavigationBarItem(
                icon: FaIcon(FontAwesomeIcons.homeUser), label: 'Utama'),
            BottomNavigationBarItem(
                icon: FaIcon(FontAwesomeIcons.circleUser), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  SlidingBox utamaScreen(Size screenSize) {
    return SlidingBox(
      draggableIconBackColor: const Color.fromARGB(255, 255, 255, 255),
      draggableIconVisible: true,
      collapsed: true,
      maxHeight: screenSize.height,
      minHeight: screenSize.height * .6,
      body: SizedBox(
        width: screenSize.width,
        height: screenSize.height * .9, // Berikan ukuran terbatas pada Stack
        child: Stack(
          children: [
            Positioned(
              left: 16,
              child: Container(
                width: screenSize.width - 32,
                height: screenSize.height * 0.9,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(10),
                    right: Radius.circular(10),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(1),
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onDoubleTap: () {
                          print("ditekan 2 kali saja");
                        },
                        child: CardWidget(
                          task: newList[index],
                        ),
                      );
                    },
                    itemCount: newList.length,
                    separatorBuilder: (context, index) {
                      return const SizedBox(
                        height: 8,
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      backdrop: Backdrop(
        fading: true,
        body: Stack(
          children: <Widget>[
            Transform.rotate(
              angle: 3.14159,
              child: SizedBox(
                height: screenSize.height,
                width: screenSize.width,
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/bg_atas.jpg'),
                      fit: BoxFit.cover, // Sesuaikan dengan kebutuhan Anda
                    ),
                  ),
                ),
              ),
            ),
            menuAtas(screenSize),
          ],
        ),
      ),
    );
  }

  Container menuAtas(Size screenSize) {
    return Container(
      margin: EdgeInsets.only(
          left: 10,
          right: 10,
          top: screenSize.height * .05,
          bottom: screenSize.height * .05),
      child: Row(
        children: <Widget>[
          Container(
            width: screenSize.width * .65,
            // height: screenSize.height * .9,
            decoration: const BoxDecoration(
              color: AppConstants.secondGrayColorTrans,
              borderRadius: BorderRadius.all(
                Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    "Selamat Datang, \nDinas Penanaman Modal dan Perizinan Terpadu Satu Pintu Kabupaten Halamahera Timur",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Jalan Karunrung Raya 1 Nomor 1",
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    formattedDate.toString(),
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            // color: Colors.amber,
            width: screenSize.width * .29,
            child: Center(
                child: Container(
              width: screenSize.width * .2,
              height: screenSize.height * .1,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                image: DecorationImage(
                    image: AssetImage('assets/images/logo.png'),
                    fit: BoxFit.cover),
              ),
            )),
          )
        ],
      ),
    );
  }
}
