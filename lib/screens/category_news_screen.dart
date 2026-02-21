import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../services/news_service.dart';
import 'article_details_screen.dart';

class CategoryNewsScreen extends StatefulWidget {
  final String category;

  const CategoryNewsScreen({super.key, required this.category});

  @override
  State<CategoryNewsScreen> createState() => _CategoryNewsScreenState();
}

class _CategoryNewsScreenState extends State<CategoryNewsScreen> {
  List<ArticleModel> allArticles = [];
  List<ArticleModel> filteredArticles = [];
  bool isLoading = true;
  int page = 1;
  bool isLoadingMore = false;
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    fetchNews();
    _scrollController.addListener(_scrollListener);
  }
  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      loadMore();
    }
  }

  void fetchNews() async {
    try {
      final result =
      await NewsService().getNews(widget.category.toLowerCase(), page: page);

      print("Articles count: ${result.length}");

      setState(() {
        allArticles = result;
        filteredArticles = result;
        isLoading = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }
  void loadMore() async {
    if (isLoadingMore) return;

    setState(() {
      isLoadingMore = true;
      print("Loading page: $page");
    });

    page++;

    final newArticles =
    await NewsService().getNews(widget.category.toLowerCase(), page: page);

    setState(() {
      allArticles.addAll(newArticles);
      filteredArticles = allArticles;
      isLoadingMore = false;
    });
  }

  void search(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredArticles = allArticles;
      });
      return;
    }

    final results = allArticles.where((article) {
      return article.title
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredArticles = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          widget.category,
          style: const TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🔎 Search Bar
            TextField(
              onChanged: search,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search in this category",
                hintStyle:
                const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search,
                    color: Colors.white),
                filled: true,
                fillColor: const Color(0xFF1E1E1E),
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 📰 News List
            Expanded(
              child: filteredArticles.isEmpty
                  ? const Center(
                child: Text(
                  "No articles found",
                  style: TextStyle(
                      color: Colors.white),
                ),
              )
                  : ListView.builder(
                controller: _scrollController,
                itemCount: filteredArticles.length + (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index < filteredArticles.length) {
                    final article = filteredArticles[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ArticleDetailsScreen(article: article),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1E1E),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (article.image != null)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    article.image!,
                                    height: 180,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              const SizedBox(height: 10),
                              Text(
                                article.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                },
              ),



              ),

          ],
        ),
      ),
    );
  }
}