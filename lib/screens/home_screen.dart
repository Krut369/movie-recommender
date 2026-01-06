import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/api_service.dart';
import '../widgets/movie_grid.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/animated_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  List<Movie> _movies = [];
  bool _isLoading = false;
  String? _error;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _getRecommendations() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _movies.clear();
    });

    try {
      final result = await ApiService.recommendMovie(_controller.text.trim());
      setState(() => _movies = result);
    } catch (e) {
      setState(() => _error = "Movie not found. Try another title.");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: AnimatedHeader(controller: _animationController),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: SearchBarWidget(
                controller: _controller,
                onSearch: _getRecommendations,
              ),
            ),
          ),
          if (_isLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            SliverToBoxAdapter(child: _buildError())
          else if (_movies.isNotEmpty)
              MovieGrid(movies: _movies)
            else
              SliverFillRemaining(child: _buildEmptyState()),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Text(_error!, style: const TextStyle(color: Colors.red)),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        '🎬 Search for a movie to get started',
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }
}