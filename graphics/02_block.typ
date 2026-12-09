// Блок-схема алгоритма, реализующего программное средство.
// Оформление графического материала по СТП БГУИР 01-2024.
// Лист А3, альбомная ориентация.
// На схеме показана реализованная часть прошивки устройства.

#import "../bsuir_typst/lib/stp2024.typ"
#import "../common.typ": itl
#import "@preview/cetz:0.3.4": canvas, draw
#import draw: *

#let conf = (
  // Графа 2 основной надписи
  doc-number: "ГУИР.453501.018.02",
  // Графа 1
  title: ("Блок схема алгоритма",),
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

// Терминатор (начало/конец): прямоугольник со скруглением.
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
      width: (w - 0.8) * 1cm,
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
    name,
    box(
      width: (w - 0.8) * 1cm,
      align(center, text(body, size: 9pt, style: "normal")),
    ),
  )
}

// Разъём (соединитель) для перехода между столбцами.
#let connector(name, pos, body) = {
  let (x, y) = pos
  circle(
    (x, y),
    radius: 0.45,
    name: name,
    stroke: (paint: black, thickness: 0.9pt),
    fill: white,
  )
  content(name, text(size: 10pt, style: "normal", body))
}

// Стрелка между двумя точками или якорями.
#let arrow(..points) = line(
  ..points,
  stroke: (paint: black, thickness: 0.9pt),
  mark: (end: ">", fill: black, scale: 1.0),
)

// Подпись на линии.
#let edge-label(pos, body) = content(
  pos,
  box(fill: white, inset: 0.6pt, text(size: 8pt, style: "normal", body)),
)

#stp2024.frame(
  paper: "a3",
  flipped: true,
  type: "а",
  config: conf,
  font: "GOST type B",
)[
  #place(
    top + center,
    dy: 8mm,
    canvas(length: 1cm, {
      set-style(stroke: (paint: black, thickness: 0.9pt))

      // ===== Функциональные группы =====

      // Инициализация устройства
      rect(
        (-18.2, 12.7),
        (-4.2, -5.4),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )
      // Основной цикл
      rect(
        (1.2, 12.7),
        (18.8, -9.4),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )
      // Фоновая задача статуса
      rect(
        (-18.2, -6.4),
        (-4.2, -12.6),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )

      content(
        (-11.2, 12.15),
        text(size: 10pt, style: "normal", weight: "bold")[Инициализация устройства],
      )
      content(
        (10.0, 12.15),
        text(size: 10pt, style: "normal", weight: "bold")[Основной цикл],
      )
      content(
        (-11.2, -6.95),
        text(size: 9pt, style: "normal", weight: "bold")[Фоновая задача статуса],
      )

      // ===== Инициализация =====

      terminator("l1", (-11.2, 10.9), 8.0, 1.0, [Начало])
      process(
        "l2",
        (-11.2, 8.35),
        9.0,
        1.3,
        [Настройка тактирования],
      )
      process(
        "l3",
        (-11.2, 5.85),
        9.0,
        1.3,
        [Настройка I2C],
      )
      process(
        "l4",
        (-11.2, 3.35),
        9.0,
        1.3,
        [Инициализация TLE493D и MLX90393],
      )
      process(
        "l5",
        (-11.2, 0.85),
        9.0,
        1.3,
        [Инициализация USB],
      )
      process(
        "l6",
        (-11.2, -1.65),
        9.0,
        1.3,
        [Запуск задач USB, ориентации, позиционирования и статуса],
      )

      connector("c1", (-11.2, -3.6), [#pad(left: -0.3em)[1]])
      content(
        (-10.0, -3.6),
        anchor: "west",
        text(size: 8pt, style: "normal")[к основному циклу],
      )

      arrow("l1.south", "l2.north")
      arrow("l2.south", "l3.north")
      arrow("l3.south", "l4.north")
      arrow("l4.south", "l5.north")
      arrow("l5.south", "l6.north")
      arrow("l6.south", (-11.2, -3.15))

      // ===== Основной цикл =====

      connector("c2", (10.0, 11.2), [#pad(left: -0.3em)[1]])
      content(
        (11.3, 11.2),
        anchor: "west",
        text(size: 8pt, style: "normal")[из инициализации],
      )

      process(
        "r1",
        (10.0, 9.6),
        10.0,
        1.3,
        [Опрос датчиков по I2C каждые 100 мс],
      )
      diamond(
        "r2",
        (10.0, 7.2),
        8.0,
        2.0,
        [Ошибка \
          чтения?],
      )
      process(
        "r3",
        (10.0, 4.8),
        10.0,
        1.3,
        [Экспоненциальный скользящий фильтр],
      )
      process(
        "r4",
        (10.0, 2.4),
        10.0,
        1.3,
        [Определение точек под датчиками],
      )
      process(
        "r5",
        (10.0, 0.0),
        10.0,
        1.3,
        [Вычисление матрицы поворота и углов Эйлера],
      )
      process(
        "r6",
        (10.0, -2.4),
        10.0,
        1.3,
        [Вычисление приращения углов и формирование отчета],
      )
      process(
        "r7",
        (10.0, -4.8),
        10.0,
        1.3,
        [Постановка в очередь передачи по HID],
      )
      diamond(
        "r8",
        (10.0, -7.1),
        8.0,
        2.0,
        [Продолжать \
          работу?],
      )
      terminator("r9", (10.0, -8.9), 8.0, 0.9, [Конец])

      // Обработка ошибки измерения
      process(
        "err",
        (3.3, 7.2),
        3.4,
        1.4,
        [Запись ошибки \
          в журнал],
      )

      arrow((10.0, 10.75), "r1.north")
      arrow("r1.south", (10.0, 8.2))
      arrow((10.0, 6.2), "r3.north")
      edge-label((10.6, 5.85), [нет])
      arrow("r3.south", "r4.north")
      arrow("r4.south", "r5.north")
      arrow("r5.south", "r6.north")
      arrow("r6.south", "r7.north")
      arrow("r7.south", (10.0, -6.2))
      arrow((10.0, -8.1), "r9.north")

      // Ветвь «да»: запись ошибки и повторный опрос
      arrow((6.0, 7.2), "err.east")
      edge-label((5.55, 7.55), [да])
      line(
        "err.north",
        ((), "|-", "r1.west"),
        "r1.west",

        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )

      // Ветвь «да»: возврат к опросу датчика
      line(
        // "r8.east",
        (14, -7.1),
        (17.5, -7.1),
        (17.5, 9.6),
        "r1.east",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      edge-label((14.45, -6.7), [да])
      // Ветвь «нет» ведёт к завершению работы

      // ===== Фоновая задача статуса =====

      process(
        "s1",
        (-11.2, -8.4),
        9.0,
        1.3,
        [Буферизация журнала defmt\
          в кольцевом буфере 1024 байта],
      )
      process(
        "s2",
        (-11.2, -10.9),
        9.0,
        1.3,
        [Передача журнала по USB CDC-ACM],
      )

      arrow("s1.south", "s2.north")

      // Непрерывная передача накопленных записей
      line(
        "s2.east",
        (-5.2, -10.9),
        (-5.2, -8.4),
        "s1.east",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )

      // Запуск фоновой задачи из блока запуска задач
      line(
        "l6.west",
        (-17.2, -1.65),
        (-17.2, -8.4),
        "s1.west",
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        mark: (end: ">", fill: black, scale: 0.9),
      )
    }),
  )
]
