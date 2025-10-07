class Skill {
  final String name;
  final String level;
  final String image;

  Skill({required this.name, required this.level, required this.image});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'],
      level: json['level'],
      image: json['image'],
    );
  }
}

class SkillsData {
  static final List<Map<String, dynamic>> skillsJson = [
    {"name": "Dribbling", "level": "Basic", "image": "https://media.tenor.com/6e23loLu99kAAAAM/dribbling-crossover.gif"},
    {"name": "Vault", "level": "Intermediate", "image": "https://media2.giphy.com/media/v1.Y2lkPTZjMDliOTUybXJtNXJsODUzZmkzdzFja2Jya3JvcWRta2l1ZzF2N2p6Z2FpNzMzdSZlcD12MV9naWZzX3NlYXJjaCZjdD1n/Z2rCFjXEBNiz8TLmxI/200.gif"},
    {"name": "Agility", "level": "Advanced", "image": "https://proactivept.com/wp-content/uploads/sites/16/2023/03/PA_Blog_Agility.jpg"},
    {"name": "Passing", "level": "Basic", "image": "https://www.shutterstock.com/shutterstock/photos/2369003627/display_1500/stock-vector-vector-illustration-of-basketball-player-bounce-pass-pass-on-basketball-minilamist-flat-icon-2369003627.jpg"},
    {"name": "Sprinting", "level": "Intermediate", "image": "https://media2.giphy.com/media/v1.Y2lkPTZjMDliOTUydmFkMXQxcW11MWJ5YjNtdjF2eGgyNmY3emt1dXZzN3g4OHZnc2RrZCZlcD12MV9naWZzX3NlYXJjaCZjdD1n/VFwqlu33Ob5ELrRXiw/200w.gif"},
    {"name": "Endurance", "level": "Advanced", "image": "https://media3.giphy.com/media/CNvfht0jihNuBvLvAf/source.gif"},
    {"name": "Shooting", "level": "Intermediate", "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRquV-gnv6RbTKoKhibvRCe6SBwx87utXrAOA&s"},
    {"name": "Power Serve", "level": "Advanced", "image": "https://i.ytimg.com/vi/5juYvvDIM1s/maxresdefault.jpg"},
    {"name": "Defensive Stance", "level": "Basic", "image": "https://progressiveperformance.ca/wp-content/uploads/2022/05/Defensive-Stance-Kawhi-Leonard.jpg"},
    {"name": "Ball Control", "level": "Intermediate", "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXXUAZ3hFR1wQaOZO0UiLDwhjIF7O5V_MXLQ&s"},
    {"name": "Rebounding", "level": "Basic", "image": "https://images.ctfassets.net/4f3rgqwzdznj/2IPDJgTiren3OL7eGJAuFV/f9f7ead554f27bee4e4de1e3d411a0da/woman_trampoline_exercise_1168065035.jpg"},
    {"name": "Freestyle", "level": "Advanced", "image": "https://www.swimnow.co.uk/wp-content/uploads/2020/04/push-ups-at-home-royalty-free-image-1051115188-1551110181.jpg"},
    {"name": "Precision Curling", "level": "Advanced", "image": "https://ca-times.brightspotcdn.com/dims4/default/c13ffa4/2147483647/strip/true/crop/3913x2608+0+0/resize/2000x1333!/quality/75/?url=https%3A%2F%2Fcalifornia-times-brightspot.s3.amazonaws.com%2F64%2F22%2F0b7ce37f497f9deb1968db20723e%2F910451-la-sp-winter-oly-ga-4570.jpg"},
    {"name": "Goalkeeping", "level": "Intermediate", "image": "https://www.cupello.com/application/files/5416/7596/0919/shot-stopping-min.jpg"},
    {"name": "Footwork", "level": "Basic", "image": "https://d3k81ch9hvuctc.cloudfront.net/company/N4fwr9/images/0eb5e132-de41-4a90-a569-385c313657bc.gif"},
  ];
 
  static List<Skill> getAllSkills() {
    return skillsJson.map((e) => Skill.fromJson(e)).toList();
  }
 
  static List<Skill> getSkillsByLevel(String level) {
    return getAllSkills().where((s) => s.level == level).toList();
  }

  static List<String> getLevels() {
    return skillsJson.map((e) => e['level'] as String).toSet().toList();
  }
}