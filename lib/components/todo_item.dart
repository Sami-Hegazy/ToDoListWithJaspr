import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/theme.dart';

class TodoItem extends StatelessComponent {
  final String id;
  final String title;
  final bool completed;
  final void Function(String id) onToggle;
  final void Function(String id) onDelete;

  const TodoItem({
    super.key,
    required this.id,
    required this.title,
    required this.completed,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Component build(BuildContext context) {
    return li(classes: 'todo-item${completed ? ' completed' : ''}', [
      input(
        type: InputType.checkbox,
        classes: 'todo-checkbox',
        checked: completed,
        events: {
          'change': (_) => onToggle(id),
        },
      ),
      span(classes: 'todo-title', [.text(title)]),
      button(
        classes: 'delete-btn',
        onClick: () => onDelete(id),
        [.text('✕')],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.todo-item', [
      css('&').styles(
        display: .flex,
        padding: .symmetric(horizontal: 1.rem, vertical: 0.75.rem),
        border: .only(
          bottom: .solid(color: borderColor, width: 1.px),
        ),
        alignItems: .center,
        gap: .all(0.75.rem),
      ),
      css('&:first-child').styles(
        border: .only(
          top: .solid(color: borderColor, width: 1.px),
          bottom: .solid(color: borderColor, width: 1.px),
        ),
      ),
      css('&.completed .todo-title').styles(
        color: const Color('#AAA'),
        textDecoration: TextDecoration(line: TextDecorationLine.lineThrough),
      ),
    ]),
    css('.todo-checkbox').styles(
      width: 1.2.em,
      height: 1.2.em,
      cursor: .pointer,
    ),
    css('.todo-title').styles(
      flex: Flex(grow: 1),
      fontSize: 1.rem,
    ),
    css('.delete-btn', [
      css('&').styles(
        padding: .symmetric(horizontal: 0.5.rem, vertical: 0.25.rem),
        border: .unset,
        radius: .all(.circular(4.px)),
        cursor: .pointer,
        color: dangerColor,
        fontSize: 1.rem,
        backgroundColor: Colors.transparent,
      ),
      css('&:hover').styles(
        backgroundColor: const Color('#FEE'),
      ),
    ]),
  ];
}
