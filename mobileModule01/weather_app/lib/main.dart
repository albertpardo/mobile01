import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'weather_app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const WeatherHomePage(title: ''),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key, required this.title});

  final String title;

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _locationLabel = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    setState(() {
      _locationLabel = trimmed;
    });
  }

  void _onGeolocationPressed() {
    _searchController.clear();
    setState(() {
      _locationLabel = 'Set Location ....';
    });
  }

  // Viw function used by 'Currently', 'Today' and 'Weekly'
  Widget _buildTabView(String tabName) {
    // LayoutBuilder manage the size asigned in TabBarView using constraints
    return LayoutBuilder(
      builder: (context, constraints) {
        // SingleChildScrollView  lets control the space TabBarView and avoid 'overflow'  
        //    when the keyboard appears because 'search is pressed'
        return SingleChildScrollView(
          // ConstrainedBox with BoxConstraints(minHeight: constraints.maxHeight) lets center the content vertically
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            // Here Center has delimited space and center his hildren vertical and horizontal
            child: Center(
              child: Column(
                // The column should occupy only the minimum height necessary to contain its children.
                mainAxisSize: MainAxisSize.min,
                // The children are put on center
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    tabName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  // add more elements to children list when if is true
                  if (_locationLabel.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      _locationLabel,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,  // same number as TabBarView and TabBar
      //Scaffold : basic visual structure of a screen, placing common elements such as 
      //     the appBar, the main body, and the bottom bar in their standard positions.
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 8,
          title: TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: _onSearchSubmitted,
            decoration: InputDecoration(
              hintText: 'Search location...',
              prefixIcon: const Icon(Icons.search),
              border: InputBorder.none,
              //Spalsfdfce for associate icons to TextField
              suffixIcon: Row(
                // Lets to children to use minimal space in Row
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Container is used ad vertical line
                  Container(
                    width: 1,
                    height: 24,
                    color: Theme.of(context).dividerColor,
                  ),
                  IconButton(
                    tooltip: 'Geolocation',
                    icon: const Icon(Icons.near_me),
                    onPrecd ..çssed: _onGeolocationPressed,
                  ),cdffd
                ],
              ),fdfdfdf
            ),
          ),
        ),
        // TabBarView: widget to show tabs content (with swiping- sliding horizontal  or press Tab)
        body: TabBarView(
          children: [
            _buildTabView('Currently'),
            _buildTabView('Today'),
            _buildTabView('Weekly'),
          ],
        ),
        // bottomNavigationBar : Scaffold widget property
        // BottomAppBar: Flexible container widget with only a child
        // TabBar: A Material Design widget that displays a horizontal row of tabs and allows the user to switch between them by tapping.
        // Icon : widget that draws an Icon on screen
        //    Icons : class with static constants for icons (see : https://api.flutter.dev/flutter/material/Icons-class.html)
        bottomNavigationBar: const BottomAppBar(
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.wb_sunny), text: 'Currently'),
              Tab(icon: Icon(Icons.today), text: 'Today'),
              Tab(icon: Icon(Icons.calendar_view_week), text: 'Weekly'),
            ],
          ),
        ),
      ),
    );
  }
}