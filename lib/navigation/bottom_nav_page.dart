import 'package:flutter/material.dart';
import 'package:flutter_cubit_crud/ui/dummyFile.dart';
import 'package:flutter_cubit_crud/ui/home_page.dart';

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    LocalImageUploadPage(),
  
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
           {
            setState(() {
              _currentIndex = index;
            });
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Get Data",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.upload),
            label: "upload",
          ),

        ],
      ),
    );
  }

 
}
