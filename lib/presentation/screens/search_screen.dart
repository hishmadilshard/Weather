// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/datasources/weather_remote_data_source.dart';
import '../providers/weather_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<dynamic> _results = [];
  bool _loading = false;

  Future<void> _searchCity(String query) async {
    if (query.length < 2) {
      setState(() => _results = []);
      return;
    }

    setState(() => _loading = true);

    final dataSource = context.read<WeatherRemoteDataSource>();
    final data = await dataSource.searchCities(query);

    setState(() {
      _results = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search City'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _searchBox(),
            const SizedBox(height: 16),
            if (_loading) const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Expanded(child: _resultList()),
          ],
        ),
      ),
    );
  }

  /// SEARCH BAR
  Widget _searchBox() {
    return TextField(
      controller: _controller,
      onChanged: _searchCity,
      decoration: InputDecoration(
        hintText: 'Enter city name',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// RESULTS LIST
  Widget _resultList() {
    if (_results.isEmpty) {
      return const Center(
        child: Text(
          'Search for a city',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.separated(
      itemCount: _results.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final city = _results[index];
        final name = city['name'];
        final country = city['country'];

        return ListTile(
          leading: const Icon(Icons.location_city),
          title: Text(name),
          subtitle: Text(country),
          onTap: () async {
            await context
                .read<WeatherProvider>()
                .fetchWeatherByCity(name);

            if (mounted) Navigator.pop(context);
          },
        );
      },
    );
  }
}
