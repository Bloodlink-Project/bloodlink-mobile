import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _BottomNavBar(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        shape: const CircleBorder(),
        onPressed: () {},
        child: const Icon(Icons.bloodtype, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(),
              SizedBox(height: 20.h),
              _SearchBar(),
              SizedBox(height: 24.h),
              _DonateBanner(),
              SizedBox(height: 24.h),
              _TabSelector(),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView(
                  children: [
                    _DonorCard(
                      units: '5',
                      bloodType: 'B+',
                      age: '18',
                      gender: 'male',
                      location: 'Addis Ababa',
                      date: '15.12.2024',
                      reason: 'Accident',
                      status: 'Accepted',
                    ),
                    SizedBox(height: 12.h),
                    _DonorCard(
                      units: '1',
                      bloodType: 'B+',
                      age: '28',
                      gender: 'female',
                      location: 'Addis Ababa',
                      date: '15.12.2024',
                      reason: 'Pregnancy',
                      status: 'Pending',
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundImage: NetworkImage('https://via.placeholder.com/150'),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello 👋',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('How are today?', style: TextStyle(color: Colors.grey)),
          ],
        ),
        const Spacer(),
        const Icon(Icons.notifications_none),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Find nearby centers',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Icon(Icons.tune, color: Colors.white),
        ),
      ],
    );
  }
}

class _DonateBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.black, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Donate Blood, Save Lives",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("20 minutes is all that needed to save some one life",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://img.freepik.com/free-photo/portrait-doctor-holding-blood-sample-donation-campaign_23-2148721225.jpg',
              width: 60,
              height: 80,
              fit: BoxFit.cover,
            ),
          )
        ],
      ),
    );
  }
}

class _TabSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TabButton(label: 'Blood', selected: true),
        const SizedBox(width: 12),
        _TabButton(label: 'Platelets'),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;

  const _TabButton({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.red : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: TextStyle(color: selected ? Colors.white : Colors.black)),
      ),
    );
  }
}

class _DonorCard extends StatelessWidget {
  final String bloodType, age, gender, location, date, reason, status, units;

  const _DonorCard({
    required this.bloodType,
    required this.age,
    required this.gender,
    required this.location,
    required this.date,
    required this.reason,
    required this.status,
    required this.units,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5)],
      ),
      child: Row(
        children: [
          Image.asset('assets/images/logo.png',
              width: 40), // replace with actual asset
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$bloodType ($units Unit)',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold)),
                Text('$age years old $gender',
                    style: const TextStyle(fontSize: 16)),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Expanded(
                        child: Text(location,
                            style: TextStyle(
                                fontSize: 13, color: Colors.grey[700]))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _Tag(
                        label: date,
                        color: Colors.green.shade100,
                        textColor: Colors.green.shade800),
                    const SizedBox(width: 4),
                    _Tag(label: reason),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Share',
                        style: TextStyle(color: Colors.deepPurple)),
                    Text(status,
                        style: TextStyle(
                            color: status == 'Accepted'
                                ? Colors.green
                                : Colors.orange)),
                  ],
                )
              ],
            ),
          ),
          const Icon(Icons.more_vert),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;

  const _Tag({required this.label, this.color, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color: color ?? Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 12, color: textColor ?? Colors.black)),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.home, color: Colors.red),
          Icon(Icons.favorite_border),
          SizedBox(width: 40), // space for FAB
          Icon(Icons.message_outlined),
          Icon(Icons.person_outline),
        ],
      ),
    );
  }
}
