import 'dart:math';

import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class Header extends StatelessWidget {
  final String text;
  const Header({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),), 
        SizedBox(height: 15),
      ],
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen(),
    debugShowCheckedModeBanner: false,);
  }
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ваша страница"),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).colorScheme.primary,
          ),
          onPressed: () {},
        ),
      ),
      bottomNavigationBar: CustomBootomBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSection(
            username: "Иван Иванов", 
            status: "Adipisicing pariatur commodo eiusmod in. Ad culpa fugiat ex dolor aliquip sit est tempor eiusmod.",
            ),
            SizedBox(height: 15),

            ProfileControlPanel(),
            SizedBox(height: 25),

            ProfileInfoPanel(),
            SizedBox(height: 25),

            CustomImageSlider(
              images: [
                "https://wallpapers.com/images/hd/hd-background-c576i2cvgefcpk0b.jpg",
                "",
                "",
                "",
              ],
            ),
              SizedBox(height: 25),

              FeedList(
                items: [
                  FeedItem(
                    username: "глеб", 
                    dateTime: " минут назад", 
                    content: "Городские власти объявили о начале масштабного проекта по благоустройству парков и скверов. В течение следующего месяца будут установлены новые детские площадки, спортивные тренажеры и зоны отдыха для горожан."),
                    FeedItem(
                      username: "Артем", 
                      dateTime: "32 минут назад", 
                      content: "В центре города открылся новый современный кинотеатр с пятью кинозалами. В расписании - премьеры мировых блокбастеров и фестивальные картины, а для студентов действуют специальные скидки.")
                ], // Новости 
                ),
        ],
        ),
      ),
    );
  }
}
class CustomBootomBar extends StatelessWidget {
  const CustomBootomBar({super.key});
@override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow.withAlpha(20),
              offset: const Offset(0, -4),
              blurRadius: 8,
              spreadRadius: -4,
            )
          ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          
          children: [Icons.search, Icons.home, Icons.settings, Icons.logout ].map(
            (e) => IconButton(
              padding: EdgeInsets.symmetric(horizontal: 20),
              onPressed: () {},
              icon: Icon(e, color: Theme.of(context).colorScheme.primary),
            ),
          )
          .toList(),
        ),
      ),
      );
  }
}
class CustomAvatar extends StatelessWidget {
  final double raduis;
  final bool showIcon;
  const CustomAvatar({required this.raduis, this.showIcon = false, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: raduis * 2,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              border: BoxBorder.all(width: 2.5, color: Colors.white),
              shape: BoxShape.circle,
              image: DecorationImage(image: NetworkImage("https://avatar.iran.liara.run/public"),
              fit: BoxFit.cover,
              )
            ),
          ),
          if (showIcon)
          Positioned(
          right: 8,
          bottom: 8,
          child: Container(
            width: 25,
            height: 25,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              shape: BoxShape.circle,
              border: BoxBorder.all(color: Colors.white),   
            ),
            child: Icon(Icons.edit, size: 16, color: Colors.white,),
          ),
          ),
        ],
      ),
    );
  }
}

class ProfileSection extends StatelessWidget {
  final String username;
  final String status;
  const ProfileSection({required this.username, required this.status, super.key,});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomAvatar(raduis: 60, showIcon: true,),
        SizedBox(width: 20,),
        Expanded(child: 
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              username,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Text(status,
            style:
TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ))
      ],
    );
  }
}

class ProfileControlPanel extends StatelessWidget {
  const ProfileControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomButton(
          text: "Редактировать",
          onPressed: () {}),
        ),
        SizedBox(width: 10),
        Expanded(child: 
        CustomButton(
          text: "Выход",
          background: Theme.of(context).colorScheme.secondaryContainer,
          foreground: Theme.of(context).colorScheme.onSecondaryContainer,
          onPressed: () {},
          ))
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? background;
  final Color? foreground;
  const CustomButton({required this.text, required this.onPressed, this.background, this.foreground, super.key,});
@override
  Widget build(var context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: background ?? Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: foreground ?? Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }
}

class ProfileInfoPanel extends StatelessWidget {
  const ProfileInfoPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: CustomCard(
                text: "Друзья", 
                count: 204, 
                icon: Icons.people, 
                iconColor: Colors.blue,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomCard(
                  text: "Музыка", 
                  count: 1_320, 
                  icon: Icons.music_note, 
                  iconColor: Colors.red),),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: CustomCard(
                text: "Видео", 
                count: 9, 
                icon: Icons.video_collection, 
                iconColor: Colors.purple),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CustomCard(
                    text: "Чат", 
                    count: 45, 
                    icon: Icons.chat, 
                    iconColor: Colors.green),
                    ),
          ],
        )
      ],
    );
  }
}

class CustomCard extends StatelessWidget {
  final String text;
  final int count;
  final IconData icon;
  final Color iconColor;

  const CustomCard({
    required this.text,
    required this.count,
    required this.icon,
    required this.iconColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.secondaryContainer,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              "$text ($count)",
              softWrap: false,
              overflow: TextOverflow.fade,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),),
        ],
      ),
    );
  }
}



class CustomImageSlider extends StatelessWidget {
  final List<String> images;
  const CustomImageSlider({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Header(text: "Фотографии"),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                SizedBox(width: 20),
                ...images.map(
                  (e) => Padding(
                    padding: EdgeInsetsGeometry.all(3),
                    child: Image.network(
                      e,
                      fit: BoxFit.cover,
                      width: 140,
                      height: 140,
                    ),
                    ),
                ),
                SizedBox(width: 20),
              ],
            ),
          ),
      ],
    );
  }
}

class FeedList extends StatelessWidget {
  final List<FeedItem> items;
  const FeedList({required this.items,super.key});
@override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Header(text: "Новости"),
        ...items,
      ],
    );
  }
}

class FeedItem extends StatelessWidget {
  final String username;
  final String dateTime;
  final String content;
  const FeedItem({
    super.key, 
    required this.username,
    required this.dateTime,
    required this.content,
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
                    CustomAvatar(raduis: 25),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(username),
            Text(
              dateTime,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
          ],
        ),
        SizedBox(height: 8),
        Text(content),
        SizedBox(height: 15),
      ],
    );
  }
}