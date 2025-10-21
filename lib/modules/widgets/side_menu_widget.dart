import 'package:edu_app/core/providers/core_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../export_ui_imports.dart';


class CustomDrawer extends ConsumerWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Container(
            padding: EdgeInsets.only(top: 50, bottom: 20),
            // margin: ,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.png"),
                fit: BoxFit.fitWidth,
              ),
              // color: Theme.of(context).primaryColor,
              // borderRadius: BorderRadius.only(
              //   bottomLeft: Radius.circular(30),
              //   bottomRight: Radius.circular(30),
              // ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 30,
                        child: Image.asset("assets/images/visitor2.png"),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'مرحباً, ${ref.watch(userProvider)?.name}',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                _buildTrackButton(
                    "assets/images/pen.svg", " اعادة تحديد المستوى"),
              ],
            ),
          ),

          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text("الإعدادات",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),

          SizedBox(height: 10),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuItem(
                    Image.asset("assets/images/profile.png"), "الملف الشخصي",
                        () {
                      // Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (ctx) => ProfileScreen(
                      //           user: Provider.of<AuthProvider>(context,
                      //                   listen: false)
                      //               .mobileUser!,
                      //         )));
                    }),
                _buildMenuItem(
                    Image.asset("assets/images/help-center.png"), "مركز المساعدة",
                        () {
                      // Navigator.of(context).push(
                      //     MaterialPageRoute(builder: (ctx) => HelpCenterScreen()));
                    }),
                _buildMenuItem(Image.asset("assets/images/payment-methods.png"),
                    "طرق الدفع", () {
                      // Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (ctx) => PaymentMethodsPage()));
                    }),
                _buildMenuItem(
                    Image.asset("assets/images/privacy-policy.png"), "سياسة الخصوصية",
                        () {
                      // Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (ctx) => PrivacyPolicyScreen()));
                    }),
                _buildMenuItem(Image.asset("assets/images/share.png"),
                    "المشاركة مع الأصدقاء", () {
                      // Navigator.of(context).push(MaterialPageRoute(
                      //     builder: (ctx) => ShareWithFriendsScreen()));
                    }),
                _buildMenuItem(Image.asset("assets/images/settings.png"),
                    "الإعدادات", null),
                _buildMenuItem(
                    Icon(Icons.info, color: Theme.of(context).primaryColor),
                    "عن التطبيق", () {
                  // Navigator.of(context).push(
                  //     MaterialPageRoute(builder: (ctx) => AboutAppScreen()));
                }),
                _buildMenuItem(
                    Image.asset("assets/images/log-out.png"), "تسجيل الخروج",
                        () {
                      // Navigator.of(context).pushAndRemoveUntil(
                      //     MaterialPageRoute(builder: (ctx) => LoginScreen()),
                      //     (_) => false);
                      // Provider.of<AuthProvider>(context, listen: false)
                      //     .mobileUser!
                      //     .logout();
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackButton(String url, String title) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: [
          SvgPicture.asset(url),
          // SizedBox(width: 5),
          Text(title,
              style: AppTextStyle.bold.copyWith(fontSize: 14)
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(Widget icon, String title, var navigatorFunction) {
    return ListTile(
      leading: icon,
      title: AutoSizeText(title, style: AppTextStyle.bold.copyWith(fontSize: 14)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {
        navigatorFunction();
      },
    );
  }
}
