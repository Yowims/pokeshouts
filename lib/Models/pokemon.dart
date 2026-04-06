class Pokemon {
  int index;
  String name;
  String imageUrl;
  String shoutUrl;

  Pokemon({required this.index, required this.name, required this.imageUrl, required this.shoutUrl});

  factory Pokemon.empty() {
    return Pokemon(index: 0, name: "", imageUrl: "", shoutUrl: "");
  }
}
