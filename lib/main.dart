import 'package:flutter/material.dart';

void main() {
  runApp(KompyuterApp());
}

class KompyuterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kompyuterlar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: KompyuterHomePage(),
    );
  }
}

class KompyuterHomePage extends StatefulWidget {
  @override
  _KompyuterHomePageState createState() => _KompyuterHomePageState();
}

class _KompyuterHomePageState extends State<KompyuterHomePage> {
  // 💻 Kompyuter markalari ro‘yxati
  List<Map<String, String>> kompyuterlar = [
    {
      "nom": "Apple MacBook",
      "info": "MacOS tizimi asosida ishlaydi. Dizayn va xavfsizlik bilan mashhur.",
      "ustoz": "Eng mashhur modeli: MacBook Pro",
    },
    {
      "nom": "Dell",
      "info": "Ishonchliligi va biznes segmentida keng qo‘llanilishi bilan mashhur.",
      "ustoz": "Eng mashhur seriyasi: XPS",
    },
    {
      "nom": "HP",
      "info": "Ko‘p funksiyali va arzon narxlarda mavjud.",
      "ustoz": "Eng mashhur modeli: HP Pavilion",
    },
    {
      "nom": "Lenovo",
      "info": "Dunyodagi eng yirik kompyuter ishlab chiqaruvchilardan biri.",
      "ustoz": "Eng mashhur seriyasi: ThinkPad",
    },
    {
      "nom": "Asus",
      "info": "O‘yinchi va professional dizaynerlar uchun kuchli noutbuklar.",
      "ustoz": "Eng mashhur modeli: ROG Strix",
    },
    {
      "nom": "Acer",
      "info": "Arzon va o‘rtacha narxdagi noutbuklar bilan tanilgan.",
      "ustoz": "Eng mashhur modeli: Aspire",
    },
  ];

  Map<String, String>? tanlangan;

  void _qidiruv() async {
    final natija = await showSearch(
      context: context,
      delegate: KompyuterSearchDelegate(kompyuterlar),
    );

    if (natija != null) {
      setState(() {
        tanlangan = natija;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Row(
          children: [
            Icon(Icons.computer, color: Colors.white),
            SizedBox(width: 8),
            Text("Kompyuter markalari"),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: _qidiruv,
          ),
        ],
      ),
      body: Center(
        child: tanlangan == null
            ? Text(
          "Qidiruvdan kompyuterni tanlang 💻",
          style: TextStyle(fontSize: 18, color: Colors.grey[700]),
        )
            : SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kompyuter belgisi
              Icon(Icons.computer, size: 100, color: Colors.blue),
              SizedBox(height: 16),
              // Nom
              Text(
                tanlangan!["nom"]!,
                style:
                TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              // Ma’lumot
              Text(
                tanlangan!["info"]!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey[800]),
              ),
              SizedBox(height: 20),
              // Mashhur model
              Text(
                tanlangan!["ustoz"]!,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔍 Qidiruv SearchDelegate
class KompyuterSearchDelegate extends SearchDelegate {
  final List<Map<String, String>> kompyuterlar;

  KompyuterSearchDelegate(this.kompyuterlar);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = kompyuterlar
        .where((j) => j["nom"]!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final komp = results[index];
        return ListTile(
          leading: Icon(Icons.computer, color: Colors.blue),
          title: Text(komp["nom"]!),
          subtitle: Text(komp["info"]!),
          onTap: () {
            close(context, komp);
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = kompyuterlar
        .where((j) => j["nom"]!.toLowerCase().startsWith(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final komp = suggestions[index];
        return ListTile(
          leading: Icon(Icons.computer, color: Colors.blue),
          title: Text(komp["nom"]!),
          subtitle: Text(komp["info"]!),
          onTap: () {
            query = komp["nom"]!;
            showResults(context);
          },
        );
      },
    );
  }
}
