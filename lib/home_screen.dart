import 'package:flutter/material.dart';
import 'skills_data.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
   

    List<Skill> basic = SkillsData.getSkillsByLevel("Basic");
    List<Skill> intermediate = SkillsData.getSkillsByLevel("Intermediate");
    List<Skill> advanced = SkillsData.getSkillsByLevel("Advanced");

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.white.withOpacity(0.9),),
          onPressed: () {},
        ),
        title: Text(
          "🏆 Sports Skills",
          style: TextStyle(
            fontSize: screenWidth * 0.06, 
            fontWeight: FontWeight.bold,
            color: Colors.white.withOpacity(0.9),
           
          ),
         ),
         actions: [IconButton(onPressed: () {}, icon: Icon(Icons.settings, color: Colors.white,))],  
         
        centerTitle: true,
      ),
      body: Container(
        color: Colors.white, 
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: screenHeight * 0.25,
                            child: skillCarousel("Basic", basic, Colors.black87, screenHeight, screenWidth),
                          ),
                          SizedBox(height: screenHeight * 0.02),
                          SizedBox(
                            height: screenHeight * 0.25,
                            child: skillCarousel("Intermediate", intermediate, Colors.black87, screenHeight, screenWidth),
                          ),
                          SizedBox(height: screenHeight * 0.02),
                          SizedBox(
                            height: screenHeight * 0.25,
                            child: skillCarousel("Advanced", advanced, Colors.black87, screenHeight, screenWidth),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Reusable widget for horizontal carousel
  Widget skillCarousel(String title, List<Skill> skills, Color titleColor, double screenHeight, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: screenWidth * 0.055,
            fontWeight: FontWeight.bold,
            color: titleColor,
          ),
        ),
        SizedBox(height: screenHeight * 0.01),
        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: skills.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: screenWidth * 0.04),
                child: TappableSkillCard(
                  skill: skills[index],
                  screenHeight: screenHeight,
                  screenWidth: screenWidth,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Separate tappable skill card with visual feedback 
class TappableSkillCard extends StatefulWidget {
  final Skill skill;
  final double screenHeight;
  final double screenWidth;

  const TappableSkillCard({
    super.key,
    required this.skill,
    required this.screenHeight,
    required this.screenWidth,
  });

  @override
  State<TappableSkillCard> createState() => _TappableSkillCardState();
}

class _TappableSkillCardState extends State<TappableSkillCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // function here,for future use
      },
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        curve: Curves.easeInOut,
        child: Container(
          width: widget.screenWidth * 0.4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white, 
            border: Border.all(
              color: Colors.grey.shade300, 
              width: 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: widget.screenHeight * 0.16,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  color: _isPressed ? Colors.grey[100] : Colors.transparent,
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Stack(
                    children: [
                      Image.network(
                        widget.skill.image,
                        height: widget.screenHeight * 0.16,
                        width: widget.screenWidth * 0.4,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: widget.screenHeight * 0.16,
                            width: widget.screenWidth * 0.4,
                            color: Colors.grey[300],
                            child: const Icon(Icons.image, color: Colors.grey),
                          );
                        },
                      ),
                      // tap effect
                      if (_isPressed)
                        Container(
                          height: widget.screenHeight * 0.16,
                          width: widget.screenWidth * 0.4,
                          color: Colors.black.withOpacity(0.1),
                        ),
                    ],
                  ),
                ),
              ),
              
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: widget.screenWidth * 0.02,
                  vertical: widget.screenHeight * 0.01,
                ),
                child: Text(
                  widget.skill.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: widget.screenWidth * 0.035,
                    fontWeight: FontWeight.w600,
                    color: _isPressed ? Colors.blue : Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}