SwiftUI Mood Counter — Краткая теория
@State — property wrapper для отслеживания изменений данных. При изменении count SwiftUI автоматически перерисовывает все View, которые это значение используют.
VStack — вертикальный стек для расположения элементов. Параметр spacing: 8 задает расстояние между элементами.
Custom View (HWButton) — собственный компонент, который conformит к View. Принимает параметры (text, action) и возвращает UI.
Modifiers — методы, которые изменяют свойства View. Применяются цепочкой:

.padding() — добавляет отступы
.foregroundStyle() — цвет текста
.background() — фоновый цвет
.cornerRadius() — скругленные углы
.frame(maxWidth: .infinity) — растягивание на всю ширину

RoundedRectangle со .stroke() — рисует скруглённый border без заливки фона.
@Environment — доступ к глобальному контексту View. \.isEnabled отслеживает, активна ли кнопка. Автоматически меняется при .disabled().
.disabled() — отключает интерактивность View. Условие count == 0 отключает кнопку Reset когда счетчик нулевой.
.opacity() — прозрачность View (от 0 до 1). Используется для визуального feedback: неактивная кнопка полупрозрачна.
Conditional logic — if-else выражения в функциях для вычисления mood() и moodColor() в зависимости от значения count.
.foregroundStyle(moodColor()) — применяет цвет из функции к тексту настроения.

