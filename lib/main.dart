import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.grey),
      // coolors.co = web warna
      home: MyHome()
    );
  }
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tugas week 4',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Halaman Utama'), 
          backgroundColor: Colors.brown,
          actions: [
              IconButton(onPressed: () {
                print('Button Notif');
              }, icon: Icon(Icons.notifications)),
              IconButton(onPressed: () {
                print('Button Setting');
              }, icon: Icon(Icons.settings))
            ],
        ),
        body: Center(child: Column( 
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ini adalah Body'),
            Icon(Icons.home, ),
          ]
          )),
          floatingActionButton: FloatingActionButton(onPressed: () {
            print('floating Action Button');
          },
          child: Icon(Icons.incomplete_circle, size: 20.0,),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          drawer: Drawer(
                  child: ListView(
                    children: [
                      UserAccountsDrawerHeader(
                        accountName: const Text("Vibra Ayu Karisma"),
                        accountEmail: const Text("karismaavibraa@gmail.com"),
                        currentAccountPicture: const CircleAvatar(
                          backgroundImage: NetworkImage(
                              "https://images.unsplash.com/photo-1600486913747-55e5470d6f40?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80"),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[900],
                        ),
                        otherAccountsPictures: const [
                          // CircleAvatar(
                          //   backgroundColor: Colors.white,
                          //   backgroundImage: NetworkImage(
                          //       "https://randomuser.me/api/portraits/women/74.jpg"),
                          // ),
                          // CircleAvatar(
                          //   backgroundColor: Colors.white,
                          //   backgroundImage: NetworkImage(
                          //       "https://randomuser.me/api/portraits/men/47.jpg"),
                          // ),
                        ],
                      ),
                      ListTile(
                        leading: const Icon(Icons.home),
                        title: const Text("Home"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text("About"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(Icons.rule),
                        title: const Text("TOS"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(Icons.privacy_tip),
                        title: const Text("Privacy Policy"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.logout,
                        ),
                        title: const Text("Logout"),
                        onTap: () {},
                      )
                    ],
                  ),
                ),
                bottomNavigationBar: BottomNavigationBar(
                  items: [
                    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Person'),
                    // BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
                    // BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
                  ]),
      ),
    );
  }
}