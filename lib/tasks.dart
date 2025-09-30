import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Task1Section1 extends StatelessWidget {
  const Task1Section1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Static vs Interactive Profile")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          StaticProfileCard(),
          SizedBox(height: 20),
          InteractiveProfileCard(),
        ],
      ),
    );
  }
}

class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text("John Doe"),
        subtitle: Text("john.doe@email.com"),
      ),
    );
  }
}

class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});
  @override
  State<InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text("Jane Smith"),
        subtitle: Text("jane.smith@email.com"),
      ),
    );
  }
}

class Task2Section1 extends StatelessWidget {
  const Task2Section1({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ProductCard(productName: "Laptop", price: 1299.99),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;
  const ProductCard({super.key, required this.productName, required this.price});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(productName),
        subtitle: Text("\$${price.toStringAsFixed(2)}"),
      ),
    );
  }
}

class Task3Section1 extends StatelessWidget {
  const Task3Section1({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: LikeButton()));
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});
  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: Colors.red,
      size: 50,
    );
  }
}

class Task4Section1 extends StatelessWidget {
  const Task4Section1({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: InteractiveLikeButton()));
  }
}

class InteractiveLikeButton extends StatefulWidget {
  const InteractiveLikeButton({super.key});
  @override
  State<InteractiveLikeButton> createState() => _InteractiveLikeButtonState();
}

class _InteractiveLikeButtonState extends State<InteractiveLikeButton> {
  bool _isLiked = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
        size: 50,
      ),
      onPressed: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
    );
  }
}

class Task5Section1 extends StatefulWidget {
  const Task5Section1({super.key});
  @override
  State<Task5Section1> createState() => _Task5Section1State();
}

class _Task5Section1State extends State<Task5Section1> {
  String _userName = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Username Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: "Enter username"),
              onChanged: (val) {
                setState(() {
                  _userName = val;
                });
              },
            ),
            const SizedBox(height: 20),
            Text("Current: $_userName"),
          ],
        ),
      ),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("setState Counter")),
      body: Center(child: Text("Count: $_counter")),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Task2Section2 extends StatefulWidget {
  const Task2Section2({super.key});
  @override
  State<Task2Section2> createState() => _Task2Section2State();
}

class _Task2Section2State extends State<Task2Section2> {
  int _counter = 0;
  void _increment() => setState(() => _counter++);
  void _decrement() => setState(() => _counter--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Count: $_counter")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _decrement, child: const Icon(Icons.remove)),
          const SizedBox(width: 10),
          FloatingActionButton(onPressed: _increment, child: const Icon(Icons.add)),
        ],
      ),
    );
  }
}

class Task3Section2 extends StatefulWidget {
  const Task3Section2({super.key});
  @override
  State<Task3Section2> createState() => _Task3Section2State();
}

class _Task3Section2State extends State<Task3Section2> {
  bool _isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isVisible) const Text("Hello, I am visible!"),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isVisible = !_isVisible;
                });
              },
              child: const Text("Toggle"),
            )
          ],
        ),
      ),
    );
  }
}

class Task4Section2 extends StatefulWidget {
  const Task4Section2({super.key});
  @override
  State<Task4Section2> createState() => _Task4Section2State();
}

class _Task4Section2State extends State<Task4Section2> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _items = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: _controller),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _items.add(_controller.text);
                _controller.clear();
              });
            },
            child: const Text("Add"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, i) => ListTile(title: Text(_items[i])),
            ),
          )
        ],
      ),
    );
  }
}

class Task5Section2 extends StatefulWidget {
  const Task5Section2({super.key});
  @override
  State<Task5Section2> createState() => _Task5Section2State();
}

class _Task5Section2State extends State<Task5Section2> {
  Color _color = Colors.red;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 200, height: 200, color: _color),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () => setState(() => _color = Colors.red), child: const Text("Red")),
              ElevatedButton(onPressed: () => setState(() => _color = Colors.green), child: const Text("Green")),
              ElevatedButton(onPressed: () => setState(() => _color = Colors.blue), child: const Text("Blue")),
            ],
          )
        ],
      ),
    );
  }
}

class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});
  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;
  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("The Switch is: ${_isActive ? "ON" : "OFF"}"),
        InteractiveSwitch(isActive: _isActive, onChanged: _handleSwitchChanged),
      ],
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;
  const InteractiveSwitch({super.key, required this.isActive, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    return Switch(value: isActive, onChanged: onChanged);
  }
}

class GreetingParent extends StatelessWidget {
  const GreetingParent({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Greeting(name: "Guest")));
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});
  @override
  Widget build(BuildContext context) {
    return Text("Hello, $name");
  }
}

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});
  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0;
  void _updateCelsius(String val) {
    setState(() {
      _celsius = double.tryParse(val) ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CelsiusInput(onChanged: _updateCelsius),
          FahrenheitDisplay(celsius: _celsius),
        ],
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const CelsiusInput({super.key, required this.onChanged});
  @override
  Widget build(BuildContext context) {
    return TextField(onChanged: onChanged);
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;
  const FahrenheitDisplay({super.key, required this.celsius});
  @override
  Widget build(BuildContext context) {
    double f = celsius * 9 / 5 + 32;
    return Text("Fahrenheit: $f");
  }
}

class SatisfactionSurvey extends StatefulWidget {
  const SatisfactionSurvey({super.key});
  @override
  State<SatisfactionSurvey> createState() => _SatisfactionSurveyState();
}

class _SatisfactionSurveyState extends State<SatisfactionSurvey> {
  double _satisfaction = 5.0;
  String get message {
    if (_satisfaction < 3) return "Awful";
    if (_satisfaction < 7) return "Okay";
    return "Great!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Slider(
            value: _satisfaction,
            min: 0,
            max: 10,
            onChanged: (v) {
              setState(() {
                _satisfaction = v;
              });
            },
          ),
          Text(message),
        ],
      ),
    );
  }
}

class GrandParent extends StatefulWidget {
  const GrandParent({super.key});
  @override
  State<GrandParent> createState() => _GrandParentState();
}

class _GrandParentState extends State<GrandParent> {
  int counter = 0;
  void _increment() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Parent(counter: counter, onIncrement: _increment),
    );
  }
}

class Parent extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  const Parent({super.key, required this.counter, required this.onIncrement});
  @override
  Widget build(BuildContext context) {
    return Child(counter: counter, onIncrement: onIncrement);
  }
}

class Child extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  const Child({super.key, required this.counter, required this.onIncrement});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Counter: $counter"),
        ElevatedButton(onPressed: onIncrement, child: const Text("Increment"))
      ],
    );
  }
}

class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Provider Counter")),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (_, counter, __) => Text("Count: ${counter.count}"),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
              onPressed: () => context.read<CounterModel>().increment(),
              child: const Icon(Icons.add)),
          FloatingActionButton(
              onPressed: () => context.read<CounterModel>().decrement(),
              child: const Icon(Icons.remove)),
          FloatingActionButton(
              onPressed: () => context.read<CounterModel>().reset(),
              child: const Icon(Icons.refresh)),
        ],
      ),
    );
  }
}

class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;
  void makeAdmin() {
    _username = "Admin";
    notifyListeners();
  }
}

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Consumer<UserModel>(builder: (_, user, __) => Text("User: ${user.username}")),
            ElevatedButton(
                onPressed: () => context.read<UserModel>().makeAdmin(),
                child: const Text("Make Admin"))
          ],
        ),
      ),
    );
  }
}

class ThemeModel extends ChangeNotifier {
  bool isDarkMode = false;
  void toggle() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }
}

class ThemeSwitcherApp extends StatelessWidget {
  const ThemeSwitcherApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (_, theme, __) {
        return MaterialApp(
          theme: theme.isDarkMode ? ThemeData.dark() : ThemeData.light(),
          home: Scaffold(
            body: Center(
              child: Switch(
                value: theme.isDarkMode,
                onChanged: (_) => context.read<ThemeModel>().toggle(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => _tasks;
  void addTask(String task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});
  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: _controller),
          ElevatedButton(
              onPressed: () {
                context.read<TodoListModel>().addTask(_controller.text);
                _controller.clear();
              },
              child: const Text("Add")),
          Expanded(
            child: Consumer<TodoListModel>(
              builder: (_, model, __) => ListView.builder(
                itemCount: model.tasks.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(model.tasks[i]),
                  trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => model.removeTask(i)),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
  
}

