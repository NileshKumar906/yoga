class YogaModel {
  final String name;
  final String description;
  final List<String> steps;
  final String category;
  final int duration;
  final String benefits;
  final String precautions;
  final String image;
  final String videoLink;

  YogaModel({
     required this.benefits,
     required this.precautions,
     required this.name,
     required this.category,
     required this.description,
     required this.steps,
     required this.duration,
     required this.image,
    required this.videoLink
});
}