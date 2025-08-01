import "package:flutter/material.dart";

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 24, 26, 32),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color.fromARGB(255, 221, 221, 221),
                      size: 34,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: SizedBox(
                      height: 60,
                      child: TextField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Search...",
                          hintStyle: const TextStyle(color: Colors.white70),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Color(0xFFFF8C42),
                          ),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 33, 27, 27),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                              color: Color(0xFFFF8C42),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(
                              color: Color(0xFFFF8C42),
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Recent Searches",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    "Clear All",
                    style: TextStyle(
                      color: Color(0xFFFF8C42),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                height: 1,
                color: const Color.fromARGB(255, 50, 50, 50),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      RecentSearch(search: "Ariana Grande"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Morgan Wallen"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Justin Bieber"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Drake"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Olivia Rodrigo"),
                      const SizedBox(height: 16),
                      RecentSearch(search: "The Weeknd"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Taylor Swift"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Juice Wrld"),
                      const SizedBox(height: 20),
                      RecentSearch(search: "Memories"),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecentSearch extends StatelessWidget {
  final String search;
  const RecentSearch({super.key, required this.search});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          search,
          style: TextStyle(
            fontSize: 16,
            color: Color.fromARGB(255, 203, 202, 202),
          ),
        ),
        Icon(Icons.close, color: Color.fromARGB(255, 203, 202, 202)),
      ],
    );
  }
}
