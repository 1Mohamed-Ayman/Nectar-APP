import 'package:flutter/material.dart';
import 'package:nectar_application/core/utils/colors.dart';
import 'package:nectar_application/core/widgets/main_button.dart';

void main() {
  runApp(const AccountScreen());
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: const ProfilePage(), backgroundColor: Colors.white),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            color: Colors.white,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: NetworkImage(
                    'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Text(
                          'Afsar Hossen',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.edit,
                          size: 16,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ),
                    const Text(
                      'lmshuvo97@gmail.com',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),

          Expanded(
            child: Container(
              color: Colors.white,
              child: ListView(
                padding: EdgeInsets.zero,
                children: const [
                  ProfileListItem(icon: Icons.receipt_long, text: 'Orders'),
                  ProfileListItem(icon: Icons.person, text: 'My Details'),
                  ProfileListItem(
                    icon: Icons.location_on,
                    text: 'Delivery Address',
                  ),
                  ProfileListItem(icon: Icons.payment, text: 'Payment Methods'),
                  ProfileListItem(
                    icon: Icons.card_giftcard,
                    text: 'Promo Cord',
                  ),
                  ProfileListItem(
                    icon: Icons.notifications,
                    text: 'Notifications',
                  ),
                  ProfileListItem(icon: Icons.help, text: 'Help'),
                  ProfileListItem(icon: Icons.info, text: 'About'),
                ],
              ),
            ),
          ),

          MainButton(width: 400, text: 'Logout', onPressed: () {}),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class ProfileListItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const ProfileListItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon),
          title: Text(text),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {},
        ),
        const Divider(height: 1),
      ],
    );
  }
}
