import 'package:flutter/material.dart';
import 'package:sincere_agro_tasks/dashboard/home_screen.dart';

class NavBarDemo extends StatefulWidget {
  const NavBarDemo({super.key});

  @override
  State<NavBarDemo> createState() => _NavBarDemoState();
}

class _NavBarDemoState extends State<NavBarDemo> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _selectedIndex == 0
          ? const HomeScreen()
          : Center(
              child: Text("Page $_selectedIndex"),
            ), // Just for testing pages
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// Custom bottom nav bar
class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Main Bottom Nav Bar
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomAppBar(
            color: Colors.white,
            shape: const CircularNotchedRectangle(),
            notchMargin: 8.0,
            child: SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildIcon(Icons.home, 0),
                  _buildIcon(Icons.grid_view, 1),
                  const SizedBox(width: 40),
                  _buildIcon(Icons.favorite, 2),
                  _buildIcon(Icons.person, 3),
                ],
              ),
            ),
          ),
        ),

        // Floating cart button
        Positioned(
          bottom: 25,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              FloatingActionButton(
                shape: CircleBorder(),
                backgroundColor: Colors.orange,
                onPressed: () {},
                child: Icon(Icons.shopping_cart, color: Colors.white),
              ),
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '1',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // icon builder
  Widget _buildIcon(IconData icon, int index) {
    return IconButton(
      icon: Icon(
        icon,
        color: selectedIndex == index ? Colors.orange : Colors.grey,
      ),
      onPressed: () => onItemTapped(index),
    );
  }
}
