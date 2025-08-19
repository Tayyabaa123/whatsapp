import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: Text('WhatsApp'),
            backgroundColor: Colors.teal,
            bottom: TabBar(
                tabs: [
                  Tab (
                    child: Icon(Icons.camera_alt),
                  ),
                  Tab(
                    child: Text('Chat'),
                  ),
                  Tab(
                    child: Text('Status'),
                  ),
                  Tab(
                    child: Text('Calls'),
                  ),
                ]
            ),
            actions: [
              Icon(Icons.search),
              SizedBox(width: 10,),
              PopupMenuButton(
                icon: Icon(Icons.more_vert_outlined),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 1,
                        child: Text('New Group'),
                    ),
                    PopupMenuItem(
                      value: 2,
                      child: Text('Settings'),
                    ),
                    PopupMenuItem(
                      value: 3,
                      child: Text('Logout'),
                    ),
                  ]
              ),
              SizedBox(width: 10,),
            ],
          ),
          body: TabBarView(
              children: [
                Text('Chat'),
                ListView.builder(
                  itemCount: 20,
                    itemBuilder: (context, index){
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage('https://i0.wp.com/issbpsychologist.com/wp-content/uploads/2021/12/Blue-uniform-girl-in-air-force.jpg?resize=480%2C441&ssl=1'),
                        ),
                        title: Text('Tayyaba'),
                        subtitle: Text('How are you?'),
                        trailing: Text('6:45PM'),
                      );
                    },
                ),
                ListView.builder(
                  itemCount: 20,
                  itemBuilder: (context, index){
                    if(index == 0){
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('New Updates'),
                            ListTile(
                              leading: Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.green,
                                      width: 3,
                                    )
                                ),
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage('https://i0.wp.com/issbpsychologist.com/wp-content/uploads/2021/12/Blue-uniform-girl-in-air-force.jpg?resize=480%2C441&ssl=1'),
                                ),
                              ),
                              title: Text('Tayyaba'),
                              subtitle: Text('35 minutes Ago'),
                            ),
                          ],
                        ),
                      );
                    }else{
                      return ListTile(
                        leading: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.green,
                                width: 3,
                              )
                          ),
                          child: CircleAvatar(
                            backgroundImage: NetworkImage('https://i0.wp.com/issbpsychologist.com/wp-content/uploads/2021/12/Blue-uniform-girl-in-air-force.jpg?resize=480%2C441&ssl=1'),
                          ),
                        ),
                        title: Text('Tayyaba'),
                        subtitle: Text('35 minutes Ago'),
                      );
                    }

                  },
                ),
                ListView.builder(
                  itemCount: 20,
                  itemBuilder: (context, index){
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage('https://i0.wp.com/issbpsychologist.com/wp-content/uploads/2021/12/Blue-uniform-girl-in-air-force.jpg?resize=480%2C441&ssl=1'),
                      ),
                      title: Text('Tayyaba'),
                      subtitle:Text(index %2 == 0? 'You missed Audio call' : 'Call Time is 6:45PM'),
                      trailing: Icon(index %2 == 0? Icons.phone : Icons.video_call),
                    );
                  },
                ),
              ]
          ),
        ),
    );
  }
}
