import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../router/customer_routes.dart';
import 'HomeAppbar.dart';
import 'components/Banner/banner_bottom.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
      if (ResponsiveBreakpoints.of(context).isMobile) {
        // Redirect to homepage on mobile
        context.pushNamed(AppRouteCustomer.homepage.name);
        return false; // Prevent default back behavior
      }
      return true; // Default behavior for desktop/tablet
    },
    child:Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: ResponsiveBreakpoints.of(context).isMobile
            ? Container(
          margin: const EdgeInsets.only(top: 35), // apply margin top only on mobile
          child: HomeAppbar(2),
        )
            : HomeAppbar(2),
      ),
      body: Column(
        children: [
          // HomeAppbar(0),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ✅ Background Image for "About Paintlib" Heading
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 400, // Adjust height
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/drawables/paint.jpg"),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 40,
                        bottom: 30,
                        height: 220,
                        child: Text(
                          'About Paintlib',
                          style: TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.bold,
                            color: Color(
                                0xFFD67932), // Orange color like reference image
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Padding(
                    // padding: const EdgeInsets.symmetric(horizontal: 20.0),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // ✅ About Us Text
                        Text(

                          "At Paintlib, we believe in making fine art accessible to everyone. Our subscription-based service allows art enthusiasts to enjoy premium canvas paintings "
                              "on a monthly rental basis. Why settle for a static décor when you can refresh your space with beautiful art, month after month, for a fraction of the cost? "
                              "Paintlib showcases a diverse collection, including landscape, modern abstract, ethnic styles like Warli, Madhubani, and Mandala, all created by renowned and emerging artists from across the globe.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors
                              .grey[800]),
                        ),
                        SizedBox(height: 15),

                        Text(
                          "Our vision is to 'Beautify the World' by connecting customers with exquisite art while promoting underrepresented artists.",
                          style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 30),

                        // ✅ "Our Services" Title
                        Text(
                          'Our Services',
                          style: TextStyle(fontSize: 50, fontWeight: FontWeight
                              .bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Paintlib offers a versatile range of services,tailored to art lovers,businesses,and interior enthusiasts",
                          style: TextStyle(fontSize: 16,),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 35),

                        // ✅ Beautiful Service Cards Grid
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 50,
                          runSpacing: 20,
                          children: [
                            _buildServiceCard(
                              icon: Icons.color_lens,
                              title: 'Monthly Painting Rentals',
                              description: "Flexible plans from ₹700/month. Change paintings monthly. "
                                  "Wide variety of styles including portrait paintings, landscapes, modern abstracts, figurative, ethnic, and traditional styles like Madhubani, Mandala, and Warli. "
                                  "Keep your décor fresh and updated by changing your paintings every month.",

                              color: Colors.blueAccent,
                            ),
                            _buildServiceCard(
                              icon: Icons.collections_bookmark,
                              title: 'Curated Art Collections',
                              description: "Transform your living, dining, bedroom, and office spaces with artwork that matches your taste and personality. "
                                  "Regularly rotating art enhances your space and creates a vibrant ambiance.",
                              color: Colors.orangeAccent,
                            ),
                            _buildServiceCard(
                              icon: Icons.person_pin_circle,
                              title: 'Personalized Art Selection',
                              description: "Our design experts help you select artwork that complements your interior style, theme, and preferences. "
                                  "Special recommendations available for seasonal themes, décor styles, or personal taste.",
                              color: Colors.greenAccent,
                            ),
                            _buildServiceCard(
                              icon: Icons.delivery_dining,
                              title: 'Seamless Delivery & Setup',
                              description: "We handle logistics, delivering artwork to your doorstep. Monthly swaps are included as per your plan. "
                                  "Our team ensures hassle-free installation to enhance your space effortlessly.",
                              color: Colors.purpleAccent,
                            ),
                            _buildServiceCard(
                              icon: Icons.shopping_bag,
                              title: 'Purchase Options',
                              description: "Loved a painting? Buy it directly at an exclusive price and make it a permanent part of your collection.",
                              color: Colors.redAccent,
                            ),
                          ],
                        ),

                        SizedBox(height: 30),

                        BannerBottom(title: '', press: () {}
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    ) );
  }

  // ✅ Updated Service Card Design
  Widget _buildServiceCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      width: 320,
      // height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color.withOpacity(0.2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: color),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 5),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}