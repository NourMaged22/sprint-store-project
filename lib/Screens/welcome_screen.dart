import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:sprints_store_project/Screens/sign_in.dart';
import 'package:sprints_store_project/Screens/sign_up.dart';
import 'package:sprints_store_project/main.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          l10n.appTitle,
          style: TextStyle(
            fontFamily: 'Suwannaphum',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor:Colors.pinkAccent[100] ,
        centerTitle: true,
        elevation: 4,
      ),
      body: Container(
        decoration: BoxDecoration(
        
        image: DecorationImage(
          
          colorFilter: ColorFilter.mode(Colors.grey[500]!, BlendMode.colorBurn),
          fit: BoxFit.cover,
          image: AssetImage('assets/images/0be453d1642fef28ed56af625a7aed30.jpg')),
      ),
        child: Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Welcome text
                    Text(
                      l10n.welcomeMessage,
                      style: TextStyle(
                        fontFamily: 'Suwannaphum',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40),
                    
                    
                    
                    SizedBox(height: 50),
                    
                    // Description text
                    Text(
                      l10n.welcomeDescription,
                      style: TextStyle(
                        fontFamily: 'Suwannaphum',
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    SizedBox(height: 40),
                    
                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignUpScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        child: Text(
                          l10n.signUp,
                          style: TextStyle(
                            fontFamily: 'Suwannaphum',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 15),
                    
                    // Sign In Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignInScreen()),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.pinkAccent,
                          side: BorderSide(color: Colors.pinkAccent, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          l10n.signIn,
                          style: TextStyle(
                            fontFamily: 'Suwannaphum',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: 30),
                    
                    // Language toggle 
                    Container(
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        border: Border.all(color: Colors.pinkAccent),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // English button
                          GestureDetector(
                            onTap: () {
                              MyApp.of(context)?.setLocale(Locale('en'));
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: !isArabic ? Colors.pinkAccent[100]: Colors.transparent,
                                borderRadius: BorderRadius.horizontal(left: Radius.circular(25)),
                              ),
                              child: Text(
                                'English',
                                style: TextStyle(
                                  fontFamily: 'Suwannaphum',
                                  fontSize: 14,
                                  color: !isArabic ? Colors.white : Colors.pinkAccent,
                                  fontWeight: !isArabic ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                          
                          // Arabic button
                          GestureDetector(
                            onTap: () {
                              MyApp.of(context)?.setLocale(Locale('ar'));
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isArabic ? Colors.pinkAccent[100] : Colors.transparent,
                                borderRadius: BorderRadius.horizontal(right: Radius.circular(25)),
                              ),
                              child: Text(
                                'العربية',
                                style: TextStyle(
                                  fontFamily: 'Suwannaphum',
                                  fontSize: 14,
                                  color: isArabic ? Colors.white : Colors.pinkAccent,
                                  fontWeight: isArabic ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}