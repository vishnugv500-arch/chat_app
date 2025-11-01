import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchcontroller = TextEditingController();
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  User user = FirebaseAuth.instance.currentUser!;

  List<Map<String, dynamic>> search = [];
  List<Map<String, dynamic>> suggestion = [];

  // ignore: avoid_types_as_parameter_names
  Future<List<Map<String, dynamic>>> searchemail(
    String query, {
    int limit = 5,
  }) async {
    if (query.isEmpty) {
      return [];
    }

    final result = await firestore
        .collection('User')
        .where('email', isGreaterThanOrEqualTo: query)
        // // ignore: prefer_interpolation_to_compose_strings
        .where('email', isLessThanOrEqualTo: '$query\uf8ff')
        .limit(limit)
        .get();

    return result.docs.map((doc) => doc.data()).toList();
  }

  void add_to_contact(String contactuid,String email,String name) async {
    final contact = await FirebaseFirestore.instance
        .collection('User')
        .doc(user.uid)
        .collection('contactlist')
        .doc(contactuid)
        .set({
          'email':email,
          'name':name,
          'uid':contactuid,
        });
      //  print(contact);
      await FirebaseFirestore.instance
        .collection('User')
        .doc(contactuid)
        .collection('contactlist')
        .doc(user.uid)
        .set({
          'email':user.email,
          'name':user.displayName,
          'uid':user.uid,
        });
  }

  void onsearchchange(String query) async {
    final res = await searchemail(query, limit: 5);
    print("Suggestions: $res");
    setState(() {
      suggestion = res;
    });
  }

  void onsearchresult() async {
    final res = await searchemail(searchcontroller.text, limit: 50);
    setState(() {
      search = res;
      suggestion = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.inversePrimary,
        ),
        actionsIconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.inversePrimary,
        ),
        title: Text(
          "Search by mail",
          style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
              controller: searchcontroller,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
                hintText: "Search email...",
                hintStyle: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.red),
                  onPressed: () {
                    onsearchresult();
                    searchcontroller.clear();
                  },
                ),
              ),
              onChanged: onsearchchange,
            ),
          ),

          if (suggestion.isNotEmpty)
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15),

              color: Color.fromARGB(255, 232, 188, 185),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: suggestion.length,
                itemBuilder: (context, index) {
                  final user = suggestion[index];
                  return ListTile(
                    title: Text(user["email"]),
                    onTap: () {
                      // searchcontroller.text = user["email"];
                      onsearchresult();
                    },
                  );
                },
              ),
            ),

          Expanded(
            child: ListView.builder(
              itemCount: search.length,
              itemBuilder: (context, index) {
                final user = search[index];
                return ListTile(
                  title: Text(
                    user['name'] ?? "no name",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                  ),
                  subtitle: Text(
                    user['email'],
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      add_to_contact( user['uid'],user['email'], user['name']);
                      Navigator.pop(context, user);
                    },
                    icon: Icon(
                      Icons.add,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
