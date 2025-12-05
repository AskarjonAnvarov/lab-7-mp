// Lab 7: Working with APIs and Networking
// Abdusamad Nigmatov
// 220063

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 7 - API & Networking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// ============================================================================
// HOME SCREEN - Navigation to all parts
// ============================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 7 - API & Networking'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Part A: Basic API Requests',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PostListScreen()),
              );
            },
            child: const Text('View Posts (Part A-D)'),
          ),
          const Divider(),
          const Text(
            'Part E: Currency API',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CurrencyScreen()),
              );
            },
            child: const Text('Currency Rates (CBU.uz)'),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PART A-D: POST LIST SCREEN
// ============================================================================

class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  List<dynamic> posts = [];
  bool isLoading = true;
  String? errorMessage;

  // Task 2 & 3: Fetch posts and decode JSON
  Future<void> fetchPosts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Task 2: Send GET request
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      // Task 2: Print response body in console
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        // Task 3: Decode JSON response
        var data = jsonDecode(response.body);
        setState(() {
          posts = data;
        });

        // Task 3: Print first post's title
        if (data.isNotEmpty) {
          print('First Post Title: ${data[0]["title"]}');
        }
      } else {
        setState(() {
          errorMessage = "Failed to load. Status Code: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Error: $e";
      });
      print('Error fetching posts: $e');
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchPosts,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PostFormScreen()),
          );
        },
        child: const Icon(Icons.add),
        tooltip: 'Create New Post',
      ),
    );
  }

  Widget _buildBody() {
    // Task 5: Show CircularProgressIndicator while loading
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Task 6: Show error message with retry button
    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[300],
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(color: Colors.red, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: fetchPosts,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // Task 4: Display all post titles in ListView
    if (posts.isEmpty) {
      return const Center(
        child: Text('No posts available'),
      );
    }

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        var post = posts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(
              post["title"] ?? 'No Title',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Post ID: ${post["id"]}',
              style: TextStyle(color: Colors.grey[600]),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            // Task 7: Navigate to details screen on tap
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PostDetailsScreen(post: post),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// ============================================================================
// PART C: POST DETAILS SCREEN
// ============================================================================

class PostDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> post;

  const PostDetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Details'),
        // Task 8: Back button (automatically provided by AppBar)
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Task 7: Display post title
            Text(
              post["title"] ?? 'No Title',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            // Task 7: Display post body
            Text(
              post["body"] ?? 'No Body',
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            // Task 8: Additional back button in body
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Posts'),
              ),
            ),
            const SizedBox(height: 16),
            // Additional info
            Card(
              color: Colors.grey[100],
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Post ID: ${post["id"]}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    if (post["userId"] != null)
                      Text(
                        'User ID: ${post["userId"]}',
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PART D: POST FORM SCREEN
// ============================================================================

class PostFormScreen extends StatefulWidget {
  const PostFormScreen({super.key});

  @override
  State<PostFormScreen> createState() => _PostFormScreenState();
}

class _PostFormScreenState extends State<PostFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  bool isSubmitting = false;

  // Task 9: Submit POST request
  Future<void> submitPost() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSubmitting = true;
    });

    try {
      final url = Uri.parse('https://reqres.in/api/posts');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'title': titleController.text,
          'body': bodyController.text,
        }),
      );

      // Task 9: Print response in console
      print('POST Response Status Code: ${response.statusCode}');
      print('POST Response Body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Task 10: Show success SnackBar
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Post submitted successfully.'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }

        // Clear form
        titleController.clear();
        bodyController.clear();
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to submit. Status: ${response.statusCode}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print('Error submitting post: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Post'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Task 9: Title TextField
            TextFormField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'Enter post title',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            // Task 9: Body TextField
            TextFormField(
              controller: bodyController,
              decoration: const InputDecoration(
                labelText: 'Body',
                hintText: 'Enter post body',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter post body';
                }
                return null;
              },
              maxLines: 5,
            ),
            const SizedBox(height: 24),
            // Task 9: Submit button
            ElevatedButton(
              onPressed: isSubmitting ? null : submitPost,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: isSubmitting
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 12),
                        Text('Submitting...'),
                      ],
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.send),
                        SizedBox(width: 8),
                        Text('Submit Post'),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// PART E: CURRENCY API SCREEN (CBU.uz)
// ============================================================================

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final dateController = TextEditingController();
  final codeController = TextEditingController();
  List<dynamic> currencies = [];
  bool isLoading = false;
  String? errorMessage;

  // Task 11: Fetch currency rates from CBU API
  Future<void> fetchRates() async {
    String date = dateController.text.trim();
    String code = codeController.text.trim().toUpperCase();

    // Build URL based on inputs
    String baseUrl = 'https://cbu.uz/ru/arkhiv-kursov-valyut/json/';
    String url;

    if (code.isNotEmpty && code != 'ALL' && date.isNotEmpty) {
      // Get one currency for a specific date
      url = '$baseUrl$code/$date/';
    } else if (date.isNotEmpty) {
      // Get all currencies for a specific date
      url = '${baseUrl}all/$date/';
    } else {
      // Get all currencies for today
      url = baseUrl;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
      currencies = [];
    });

    print('Fetching currency rates from: $url');

    try {
      final response = await http.get(Uri.parse(url));

      print('Currency API Response Status: ${response.statusCode}');
      print('Currency API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          currencies = data is List ? data : [data];
        });
      } else {
        setState(() {
          errorMessage = 'Failed to load. Status Code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: $e';
      });
      print('Error fetching currency rates: $e');
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    dateController.dispose();
    codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Rates (CBU.uz)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchRates,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          // Task 11: Input fields
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey[100],
            child: Column(
              children: [
                // Task 11: Date TextField
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(
                    labelText: 'Date (YYYY-MM-DD)',
                    hintText: 'e.g., 2024-01-15',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  keyboardType: TextInputType.datetime,
                ),
                const SizedBox(height: 12),
                // Task 11: Currency Code TextField
                TextField(
                  controller: codeController,
                  decoration: const InputDecoration(
                    labelText: 'Currency Code (USD, RUB, EUR, or all)',
                    hintText: 'Leave empty or enter "all" for all currencies',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.currency_exchange),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  textCapitalization: TextCapitalization.characters,
                ),
                const SizedBox(height: 16),
                // Task 11: Fetch Rates button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isLoading ? null : fetchRates,
                    icon: const Icon(Icons.search),
                    label: const Text('Fetch Rates'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Loading indicator
          if (isLoading)
            const Expanded(
              child: Center(child: CircularProgressIndicator()),
            ),
          // Error message
          if (errorMessage != null && !isLoading)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        errorMessage!,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // Task 11: Display results in ListView
          if (currencies.isNotEmpty && !isLoading)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    color: Colors.blue[50],
                    width: double.infinity,
                    child: Text(
                      'Found ${currencies.length} currency rate(s)',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: currencies.length,
                      itemBuilder: (context, index) {
                        var currency = currencies[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue[100],
                              child: Text(
                                currency['Ccy'] ?? 'N/A',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              currency['CcyNm_UZ'] ?? currency['CcyNm_EN'] ?? 'Unknown Currency',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  'Rate: ${currency['Rate'] ?? 'N/A'} UZS',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.blue[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                if (currency['Date'] != null)
                                  Text(
                                    'Date: ${currency['Date']}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                              ],
                            ),
                            isThreeLine: true,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          // Empty state
          if (currencies.isEmpty && !isLoading && errorMessage == null)
            const Expanded(
              child: Center(
                child: Text(
                  'Enter a date and/or currency code, then click "Fetch Rates"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

