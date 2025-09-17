import 'package:flutter/material.dart';

class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
         SizedBox(width: 10),
        InkWell(
          onTap: () {},
          child:  CircleAvatar(
            backgroundImage: AssetImage("assets/images/google.jpg"),
            backgroundColor: Colors.white,
            radius: 13,
          ),
        ),
        IconButton(
          onPressed: () {},
          icon:  Icon(Icons.facebook),
          color: Colors.blue,
          iconSize: 30,
        ),
        IconButton(
          onPressed: () {},
          icon:  Icon(Icons.apple),
          color: Colors.black,
          iconSize: 30,
        ),
         SizedBox(width: 10),
      ],
    );
  }
}
