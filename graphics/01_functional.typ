// Функциональная схема аппаратно-программной системы
// пространственного манипулятора.
// Оформление графического материала по СТП БГУИР 01-2024.

#import "../bsuir_typst/lib/stp2024.typ"
#import "@preview/cetz:0.3.4": canvas, draw
#import draw: *

#let conf = (
  // Графа 2 основной надписи
  doc-number: "ГУИР.453501.018.01",
  // Графа 1
  title: ("Функциональная схема алгоритма,",),
  doc-type: "реализующего программное средство",
  developer: "Москалёв",
  reviewer: "Калиновская",
  norm-control: "Калиновская",
  approver: "Марков",
  lit: "Т",
  current-page: "",
  total-pages: "1",
  department-group: "Кафедра информатики, гр. 453501",
)

// Прямоугольник — процесс.
#let process(name, pos, w, h, body) = {
  let (x, y) = pos
  rect(
    (x - w / 2, y + h / 2),
    (x + w / 2, y - h / 2),
    name: name,
    stroke: (paint: black, thickness: 0.9pt),
    fill: white,
  )
  content(
    name,
    box(
      width: (w - 0.6) * 1cm,
      align(center, text(body, size: 9pt, style: "normal")),
    ),
  )
}

// Терминатор (начало/конец, внешнее устройство): прямоугольник со скруглением.
#let terminator(name, pos, w, h, body) = {
  let (x, y) = pos
  rect(
    (x - w / 2, y + h / 2),
    (x + w / 2, y - h / 2),
    name: name,
    radius: h / 2,
    stroke: (paint: black, thickness: 0.9pt),
    fill: white,
  )
  content(
    name,
    box(
      width: (w - 0.6) * 1cm,
      align(center, text(body, size: 9pt, style: "normal")),
    ),
  )
}

// Параллелограмм — ввод/вывод данных.
// w, h — габаритные (максимальные) ширина и высота, как у прямоугольников.
#let parallelogram(name, pos, w, h, skew, body) = {
  let (x, y) = pos
  let mw = w - 2 * skew

  line(
    (x - mw / 2 + skew, y + h / 2),
    (x + mw / 2 + skew, y + h / 2),
    (x + mw / 2 - skew, y - h / 2),
    (x - mw / 2 - skew, y - h / 2),
    close: true,
    name: name,
    stroke: (paint: black, thickness: 0.9pt),
    fill: white,
  )
  content(
    (x, y),
    box(
      width: (w - 2 * skew - 0.8) * 1cm,
      align(center, text(body, size: 9pt, style: "normal")),
    ),
  )
}

// Ромб — условие/решение.
#let diamond(name, pos, w, h, body) = {
  let (x, y) = pos
  line(
    (x, y + h / 2),
    (x + w / 2, y),
    (x, y - h / 2),
    (x - w / 2, y),
    close: true,
    name: name,
    stroke: (paint: black, thickness: 0.9pt),
    fill: white,
  )
  content(
    (x, y),
    box(
      width: (w - 0.8) * 1cm,
      align(center, text(body, size: 9pt, style: "normal")),
    ),
  )
}

// Стрелка между двумя точками или якорями.
#let arrow(..points) = line(
  ..points,
  stroke: (paint: black, thickness: 0.9pt),
  mark: (end: ">", fill: black, scale: 1.0),
)

#stp2024.frame(paper: "a4", flipped: false, type: "а", config: conf, font: "GOST type B")[
  #place(
    top + center,
    dy: 8mm,
    canvas(length: 1cm, {
      // Заливка задаётся явно у каждой фигуры — иначе незамкнутые
      // ломаные получат белую заливку и «перекроют» границы блоков.
      set-style(stroke: (paint: black, thickness: 0.9pt))

      let cx = 0

      // Начало работы
      terminator("start", (cx, 2.8), 9.0, 1.2, [Запуск и калибровка])

      // Пользователь вращает шар
      parallelogram(
        "user",
        (cx, 0.5),
        9.0,
        1.4,
        0.45,
        [Пользователь вращает шар],
      )

      // Датчики магнитного поля
      parallelogram(
        "sensorL",
        (-3.2, -1.8),
        4.6,
        1.2,
        0.35,
        [#text(weight: "bold")[TLE493D]],
      )
      parallelogram(
        "sensorR",
        (3.2, -1.8),
        4.6,
        1.2,
        0.35,
        [#text(weight: "bold")[MLX90393]],
      )

      // Основные функциональные блоки
      process("b1", (cx, -4.2), 9.0, 1.4, [Опрос датчиков])
      process("b2", (cx, -6.5), 9.0, 1.4, [Фильтрация данных])
      process("b3", (cx, -8.8), 9.0, 1.4, [Определение ориентации])

      // Проверка изменения ориентации
      diamond(
        "d1",
        (cx, -11.5),
        7.0,
        2.4,
        [Ориентация изменилась?],
      )

      // Передача данных на ПК
      process("b4", (cx, -14.6), 9.0, 1.4, [Пересылка данных на ПК])

      // Применение вращения в Blender
      parallelogram(
        "apply",
        (cx, -17.0),
        9.0,
        1.4,
        0.45,
        [Применение вращения к объекту в Blender],
      )

      // Основной поток сверху вниз
      arrow((cx, 2.2), (cx, 1.2))
      arrow((cx, -0.2), (-3.2, -1.2))
      arrow((cx, -0.2), (3.2, -1.2))
      arrow((-3.2, -2.4), (-1.5, -3.5))
      arrow((3.2, -2.4), (1.5, -3.5))

      arrow("b1.south", "b2.north")
      arrow("b2.south", "b3.north")
      arrow((cx, -9.5), (cx, -10.3))

      // Ветвь «да»: ориентация изменилась
      arrow((cx, -12.7), (cx, -13.9))
      content(
        (0.55, -13.25),
        box(fill: white, inset: 0.5pt)[
          #text(size: 8pt, style: "normal")[да]
        ],
      )

      // Ветвь «нет»: возврат к опросу датчиков
      line(
        (-3.5, -11.5),
        (-7.5, -11.5),
        (-7.5, -4.2),
        "b1.west",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      content(
        (-5.1, -11.15),
        box(fill: white, inset: 0.5pt)[
          #text(size: 8pt, style: "normal")[нет]
        ],
      )

      // Передача данных в Blender (северная точка параллелограмма apply)
      arrow("b4.south", (cx, -16.3))

      // Обратная стрелка: от пересылки данных к опросу датчиков
      line(
        "b4.east",
        (7.5, -14.6),
        (7.5, -4.2),
        "b1.east",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      content(
        (7.85, -9.4),
        angle: 90deg,
        box(fill: white, inset: 0.5pt)[
          #text(size: 8pt, style: "normal")[обратная связь]
        ],
      )
    }),
  )
]
