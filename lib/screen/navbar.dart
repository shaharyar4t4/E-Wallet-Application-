import 'package:flutter/material.dart';
import 'package:projectapp/constant/colours.dart';
import 'package:projectapp/screen/exchange.dart';
import 'package:projectapp/screen/home.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {

  int currentvalue =0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: getCurrentView(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentvalue,
        onTap: (value){
          setState(() {
            currentvalue = value;
          });
        },
        selectedItemColor: btntxt,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.compare_arrows),label: "Exchange"),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up_sharp),label: "Live Chart"),
          BottomNavigationBarItem(icon: Icon(Icons.history),label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
        ],
      ),
    );
  }

  getCurrentView() {
    if(currentvalue  == 0){
      return const Home();
    }else if(currentvalue  == 1){
      return const Exchange();
    } else if(currentvalue  == 2){
      // return Signup();
    } else {
      return const Center(child: Text("No Fav", style: TextStyle(fontSize: 20),));
    }

  }
}
