import '../models/question.dart';

final List<Question> questions = [
  Question(
    text: 'Which programming language does Flutter use?',
    options: ['Java', 'Kotlin', 'Dart', 'Swift'],
    correctIndex: 2,
  ),
  Question(
    text: 'What widget is used for displaying a vertical list?',
    options: ['Row', 'Column', 'ListView', 'Stack'],
    correctIndex: 2,
  ),
  Question(
    text: 'Which widget is immutable?',
    options: ['StatefulWidget', 'StatelessWidget', 'InheritedWidget', 'Provider'],
    correctIndex: 1,
  ),
  Question(
    text: 'What method updates the state in StatefulWidget?',
    options: ['setState()', 'updateState()', 'build()', 'initState()'],
    correctIndex: 0,
  ),
  Question(
    text: 'What does MVVM stand for?',
    options: ['Model-View-ViewModel', 'Model-View-View', 'Manage-View-ViewModel', 'Model-Variable-View'],
    correctIndex: 0,
  ),
  Question(
    text: 'Where should business logic reside in MVVM?',
    options: ['View', 'ViewModel', 'Model', 'UI'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which widget allows stacking elements on top of each other?',
    options: ['Row', 'Stack', 'Column', 'Container'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which property is used to add padding in Flutter?',
    options: ['margin', 'padding', 'EdgeInsets', 'spacing'],
    correctIndex: 2,
  ),
  Question(
    text: 'How do you make a variable nullable in Dart?',
    options: ['int?', 'nullable int', 'int*', 'int!'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget is used for clickable buttons?',
    options: ['Text', 'ElevatedButton', 'Container', 'Icon'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which class is used to notify UI about state changes?',
    options: ['ChangeNotifier', 'State', 'BuildContext', 'Provider'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which package is commonly used for simple state management?',
    options: ['provider', 'firebase', 'sqflite', 'http'],
    correctIndex: 0,
  ),
  Question(
    text: 'What widget is used to show progress linearly?',
    options: ['CircularProgressIndicator', 'LinearProgressIndicator', 'Slider', 'ProgressBar'],
    correctIndex: 1,
  ),
  Question(
    text: 'How do you make a widget respond to taps?',
    options: ['onClick', 'onTap', 'gesture()', 'tapEvent()'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which widget is used to show a list of items with scrolling?',
    options: ['Column', 'ListView', 'Row', 'GridView'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which function is called when the app starts?',
    options: ['main()', 'runApp()', 'build()', 'initState()'],
    correctIndex: 0,
  ),
  Question(
    text: 'How do you navigate to a new screen in Flutter?',
    options: ['Navigator.push', 'Navigator.pop', 'Navigator.go', 'Navigator.route'],
    correctIndex: 0,
  ),
  Question(
    text: 'How do you remove all previous screens in navigation?',
    options: ['Navigator.pushReplacement', 'Navigator.pop', 'Navigator.pushAndRemoveUntil', 'Navigator.clear'],
    correctIndex: 2,
  ),
  Question(
    text: 'Which class stores persistent data like best scores?',
    options: ['SharedPreferences', 'SQLite', 'File', 'Provider'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget is used to animate size, color, or padding?',
    options: ['AnimatedContainer', 'Container', 'Transform', 'AnimatedWidget'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which keyword defines a class in Dart?',
    options: ['class', 'struct', 'object', 'type'],
    correctIndex: 0,
  ),
  Question(
    text: 'What does the keyword `late` do in Dart?',
    options: ['Declares a late-initialized variable', 'Makes variable final', 'For async functions', 'Lazy imports'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget changes the theme dynamically?',
    options: ['MaterialApp', 'Theme', 'ThemeMode', 'Scaffold'],
    correctIndex: 2,
  ),
  Question(
    text: 'How do you loop through a list in Dart?',
    options: ['for', 'foreach', 'both', 'none'],
    correctIndex: 2,
  ),
  Question(
    text: 'What is the correct syntax for a constructor in Dart?',
    options: ['ClassName()', 'def ClassName()', 'constructor ClassName', 'ClassName.init()'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget allows conditional display of child widgets?',
    options: ['Visibility', 'Container', 'Expanded', 'Stack'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget can wrap text and allow scrolling if too long?',
    options: ['Text', 'SingleChildScrollView', 'ListView', 'Flexible'],
    correctIndex: 1,
  ),
  Question(
    text: 'Which function in ViewModel notifies UI to rebuild?',
    options: ['notifyListeners()', 'setState()', 'updateUI()', 'refresh()'],
    correctIndex: 0,
  ),
  Question(
    text: 'Which widget is used to make text input?',
    options: ['TextField', 'Text', 'Form', 'InputBox'],
    correctIndex: 0,
  ),
  Question(
    text: 'How do you shuffle a list in Dart?',
    options: ['list.shuffle()', 'shuffle(list)', 'list.randomize()', 'list.sort()'],
    correctIndex: 0,
  ),
];
