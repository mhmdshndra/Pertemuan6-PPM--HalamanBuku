import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false, 
    home: BookListScreen(),
  ));
}

class BookListScreen extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'title': 'Algorithms to Live By: The Computer Science of Human Decisions', 
      'author': 'Brian Christian', 
      'description': 'In a dazzlingly interdisciplinary work, Brian Christian and Tom Griffiths show how algorithms developed for computers also untangle very human questions. They explain how to have better hunches and when to leave things to chance, how to deal with overwhelming choices and how best to connect with others. From finding a spouse to finding a parking spot, from organizing one’s inbox to peering into the future, Algorithms to Live By transforms the wisdom of computer science into strategies for human living.',
      'pdfUrl': 'https://philosophyofcoaching.org/v1i1/10.pdf'
    },
    {
      'title': 'Beginning Programming All-in-One Desk Reference for Dummies', 
      'author': 'Wallace Wang', 
      'description': 'Beginning Programming All In One Desk Reference For Dummies shows you how to decide what you want your program to do, turn your instructions into “machine language” that the computer understands, use programming best practices, explore the “how” and “why” of data structuring, and more. You’ll even get a look into various applications like database management, bioinformatics, computer security, and artificial intelligence. Soon you’ll realize that — wow! You’re a programmer!',
      'pdfUrl': 'https://greenteapress.com/thinkpython/thinkpython.pdf'
    },
    {
      'title': 'Streamlit for Data Science: Create interactive data apps in Python', 
      'author': 'Tyler Richards', 
      'description': 'If you work with data in Python and are looking to create data apps that showcase ML models and make beautiful interactive visualizations, then this is the ideal book for you. Streamlit for Data Science, Second Edition, shows you how to create and deploy data apps quickly, all within Python. This helps you create prototypes in hours instead of days! Written by a prolific Streamlit user and senior data scientist at Snowflake, this fully updated second edition builds on the practical nature of the previous edition with exciting updates, including connecting Streamlit to data warehouses like Snowflake, integrating Hugging Face and OpenAI models into your apps, and connecting and building apps on top of Streamlit databases. Plus, there is a totally updated code repository on GitHub to help you practice your newfound skills.',
      'pdfUrl': 'https://content.e-bookshelf.de/media/reading/L-18716949-a6f1a4bd1f.pdf'
    },
    {
      'title': 'Clean Code: A Handbook of Agile Software Craftsmanship', 
      'author': 'Robert C. Martin', 
      'description': 'Even bad code can function. But if code isn’t clean, it can bring a development organization to its knees. This book is a must-read for any programmer who wants to write better, more readable, and maintainable code.',
      'pdfUrl': 'https://greenteapress.com/thinkjava7/thinkjava.pdf'
    },
    {
      'title': 'The Pragmatic Programmer: Your Journey to Mastery', 
      'author': 'David Thomas, Andrew Hunt', 
      'description': 'This book illustrates the best approaches and major pitfalls of many different aspects of software development. Whether you are a new coder, an experienced programmer, or a manager responsible for software projects, use these lessons daily.',
      'pdfUrl': 'https://github.com/progit/progit2/releases/download/2.1.353/progit.pdf'
    },
    {
      'title': 'Code Complete: A Practical Handbook of Software Construction', 
      'author': 'Steve McConnell', 
      'description': 'Widely considered one of the best practical guides to programming, Steve McConnell’s original CODE COMPLETE has been helping developers write better software for more than a decade.',
      'pdfUrl': 'https://www.cs.cmu.edu/~15131/f15/topics/10-version-control/git-cheatsheet.pdf'
    },
    {
      'title': 'The Art of War', 
      'author': 'Sun Tzu', 
      'description': 'An ancient Chinese military treatise dating from the Late Spring and Autumn Period. The work, which is attributed to the ancient Chinese military strategist Sun Tzu, is composed of 13 chapters. Each one is devoted to a different set of skills related to warfare and how it applies to military strategy and tactics.',
      'pdfUrl': 'https://www.inf.ed.ac.uk/teaching/courses/stn/handouts/artofwar.pdf'
    },
    {
      'title': 'On War', 
      'author': 'Carl von Clausewitz', 
      'description': 'A book on war and military strategy by Prussian general Carl von Clausewitz, written mostly after the Napoleonic wars. It is one of the most important treatises on political-military analysis and strategy ever written.',
      'pdfUrl': 'https://www.files.ethz.ch/isn/125528/1364_Clausewitz.pdf'
    },
    {
      'title': 'Band of Brothers', 
      'author': 'Stephen E. Ambrose', 
      'description': 'The story of Easy Company, 506th Regiment, 101st Airborne, from their rigorous training in Georgia to the end of the war. They fought in the Battle of the Bulge and captured Hitler\'s Eagle\'s Nest at Berchtesgaden.',
      'pdfUrl': 'https://history.army.mil/html/books/100/100-11/CMH_Pub_100-11.pdf'
    },
    {
      'title': 'Ghost Fleet: A Novel of the Next World War', 
      'author': 'P.W. Singer, August Cole', 
      'description': 'What will the next global conflict look like? This novel imagines a terrifying, yet highly realistic scenario of a future world war where hackers, autonomous drones, and stealth fighters battle across land, sea, and cyberspace.',
      'pdfUrl': 'https://ndupress.ndu.edu/Portals/68/Documents/stratperspective/inss/Strategic-Perspectives-14.pdf'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Book List')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookDetailScreen(
                    title: books[index]['title']!,
                    author: books[index]['author']!,
                    description: books[index]['description']!,
                    pdfUrl: books[index]['pdfUrl']!, 
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String description;
  final String pdfUrl; 

  BookDetailScreen({
    required this.title, 
    required this.author, 
    required this.description, 
    required this.pdfUrl
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: $title', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Author: $author', style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
            SizedBox(height: 12),
            Text('Description:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(description, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(
                    builder: (context) => ReadingBookFile(
                      title: title,
                      pdfUrl: pdfUrl,
                    ),
                  ),
                );
              },
              child: Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadingBookFile extends StatelessWidget {
  final String title;
  final String pdfUrl;

  ReadingBookFile({required this.title, required this.pdfUrl});

  // Fungsi untuk mengunduh/membuka
  Future<void> _downloadFile(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          //Tombol unduh
          IconButton(
            icon: Icon(Icons.download),
            onPressed: () => _downloadFile(pdfUrl),
          ),
        ],
      ),
      body: SfPdfViewer.network(pdfUrl), 
    );
  }
}