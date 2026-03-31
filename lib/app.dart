import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'components/todo_item.dart';
import 'constants/theme.dart';

@client
class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => AppState();
}

class TodoData {
  final String id;
  final String title;
  final bool completed;

  TodoData({required this.id, required this.title, this.completed = false});

  TodoData copyWith({bool? completed}) => TodoData(id: id, title: title, completed: completed ?? this.completed);
}

class AppState extends State<App> {
  final List<TodoData> _todos = [];
  String _inputValue = '';
  int _nextId = 0;

  void _addTodo() {
    final text = _inputValue.trim();
    if (text.isEmpty) return;
    setState(() {
      _todos.add(TodoData(id: '${_nextId++}', title: text));
      _inputValue = '';
    });
  }

  void _toggleTodo(String id) {
    setState(() {
      final index = _todos.indexWhere((t) => t.id == id);
      if (index != -1) {
        _todos[index] = _todos[index].copyWith(completed: !_todos[index].completed);
      }
    });
  }

  void _deleteTodo(String id) {
    setState(() {
      _todos.removeWhere((t) => t.id == id);
    });
  }

  @override
  Component build(BuildContext context) {
    final pending = _todos.where((t) => !t.completed).length;

    return div(classes: 'app', [
      h1([.text('Todo List')]),
      div(classes: 'input-row', [
        input<String>(
          classes: 'todo-input',
          type: InputType.text,
          value: _inputValue,
          attributes: {'placeholder': 'What needs to be done?'},
          onInput: (value) {
            _inputValue = value;
          },
        ),
        button(
          classes: 'add-btn',
          onClick: _addTodo,
          [.text('Add')],
        ),
      ]),
      if (_todos.isEmpty)
        p(classes: 'empty-msg', [.text('No todos yet. Add one above!')])
      else ...[
        ul(classes: 'todo-list', [
          for (final todo in _todos)
            TodoItem(
              key: ValueKey(todo.id),
              id: todo.id,
              title: todo.title,
              completed: todo.completed,
              onToggle: _toggleTodo,
              onDelete: _deleteTodo,
            ),
        ]),
        p(classes: 'status', [.text('$pending item${pending == 1 ? '' : 's'} left')]),
      ],
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.app', [
      css('&').styles(
        display: .flex,
        maxWidth: 600.px,
        padding: .all(2.rem),
        margin: .symmetric(horizontal: .auto),
        flexDirection: .column,
        alignItems: .center,
      ),
      css('h1').styles(
        margin: .only(bottom: 1.5.rem),
        color: primaryColor,
      ),
    ]),
    css('.input-row', [
      css('&').styles(
        display: .flex,
        width: 100.percent,
        margin: .only(bottom: 1.5.rem),
        gap: .all(0.5.rem),
      ),
    ]),
    css('.todo-input', [
      css('&').styles(
        padding: .symmetric(horizontal: 1.rem, vertical: 0.75.rem),
        boxSizing: .borderBox,
        border: .all(color: borderColor, width: 1.px, style: .solid),
        radius: .all(.circular(6.px)),
        flex: Flex(grow: 1),
        fontSize: 1.rem,
      ),
      css('&:focus').styles(
        border: .all(color: primaryColor, width: 2.px, style: .solid),
      ),
    ]),
    css('.add-btn', [
      css('&').styles(
        padding: .symmetric(horizontal: 1.5.rem, vertical: 0.75.rem),
        border: .unset,
        radius: .all(.circular(6.px)),
        cursor: .pointer,
        color: Colors.white,
        fontSize: 1.rem,
        backgroundColor: primaryColor,
      ),
      css('&:hover').styles(
        backgroundColor: const Color('#014A80'),
      ),
    ]),
    css('.todo-list').styles(
      width: 100.percent,
      padding: .zero,
      margin: .zero,
      listStyle: .none,
    ),
    css('.empty-msg').styles(
      color: const Color('#888'),
      fontStyle: .italic,
    ),
    css('.status').styles(
      margin: .only(top: 1.rem),
      color: const Color('#666'),
      fontSize: 0.9.rem,
    ),
  ];
}
