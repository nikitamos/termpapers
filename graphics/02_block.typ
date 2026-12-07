// Блок-схема алгоритма, реализующего программное средство.
// Оформление графического материала по СТП БГУИР 01-2024.
// Лист А3, альбомная ориентация.

#import "../bsuir_typst/lib/stp2024.typ"
#import "../common.typ": itl
#import "@preview/cetz:0.3.4": canvas, draw
#import draw: *

#let conf = (
  // Графа 2 основной надписи
  doc-number: "ГУИР.05061202.018.02",
  // Графа 1
  title: ("Блок-схема алгоритма",),
  doc-type: "программного средства",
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

      rect(
        (-19.0, 12.7),
        (-4.3, -12.6),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )
      rect(
        (-4.0, 12.7),
        (1.7, -12.6),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )
      rect(
        (2.1, 12.7),
        (19.0, -9.5),
        stroke: (paint: black, thickness: 0.6pt, dash: "dashed"),
        fill: none,
        radius: 2pt,
      )

      content(
        (-11.65, 12.15),
        text(size: 10pt, style: "normal", weight: "bold")[Устройство (#itl[STM32F411])],
      )
      content(
        (-1.15, 12.15),
        text(size: 9pt, style: "normal", weight: "bold")[Интерфейс #itl[USB]],
      )
      content(
        (10.55, 12.15),
        text(size: 10pt, style: "normal", weight: "bold")[Персональный компьютер],
      )

      // ===== Алгоритм прошивки устройства =====

      terminator("d1", (-11.0, 10.9), 7.4, 1.0, [Пуск])
      process(
        "d2",
        (-11.0, 9.65),
        7.8,
        1.15,
        [Инициализация тактирования, \
          #itl[I2C1] и #itl[USB OTG FS]],
      )
      process(
        "d3",
        (-11.0, 8.35),
        7.8,
        1.15,
        [Создание интерфейсов \
          #itl[HID] и #itl[CDC-ACM]],
      )
      process(
        "d4",
        (-11.0, 7.05),
        7.8,
        1.15,
        [Запуск задач #itl[USB], \
          ориентации и статуса],
      )
      diamond(
        "d4a",
        (-11.0, 5.55),
        6.6,
        1.6,
        [Команда калибровки \
          от ПК?],
      )
      process(
        "cal",
        (-11.0, 3.85),
        7.2,
        1.2,
        [Сбор измерений (5 с), \
          расчёт и запись поправок],
      )
      process(
        "d5",
        (-11.0, 2.55),
        7.8,
        1.1,
        [Опрос магнитометров \
          #itl[TLE493D] по #itl[I2C]],
      )
      diamond(
        "d6",
        (-11.0, 0.95),
        6.6,
        1.6,
        [Измерение \
          корректно?],
      )
      process(
        "d7",
        (-11.0, -0.75),
        7.8,
        1.1,
        [Фильтрация сигнала \
          (сглаживание 0,4)],
      )
      process(
        "d8",
        (-11.0, -2.05),
        7.8,
        1.15,
        [Нормирование вектора, \
          решение задачи Вахбы (#itl[SVD])],
      )
      process(
        "d9",
        (-11.0, -3.35),
        7.8,
        1.15,
        [Расчёт углов Эйлера, \
          отчёт #itl[Rotation]],
      )
      process(
        "d10",
        (-11.0, -4.65),
        7.8,
        1.1,
        [Постановка в очередь \
          и передача по #itl[HID]],
      )
      diamond(
        "d11",
        (-11.0, -6.35),
        6.6,
        1.6,
        [Кнопка \
          нажата?],
      )
      diamond(
        "d12",
        (-11.0, -8.15),
        6.6,
        1.6,
        [Работа \
          продолжается?],
      )
      terminator("d13", (-11.0, -10.8), 7.4, 1.0, [Конец])

      // Обработка ошибки измерения
      process(
        "err",
        (-16.8, 0.95),
        3.4,
        1.2,
        [Запись ошибки \
          в журнал],
      )

      // Отчёт о нажатии кнопки
      process(
        "btn",
        (-16.8, -6.35),
        3.4,
        1.2,
        [Отчёт \
          #itl[Buttons]],
      )

      // Фоновая задача журналирования
      process(
        "log",
        (-16.8, -11.8),
        3.6,
        1.3,
        [Задача статуса: \
          буфер #itl[defmt] \
          и #itl[CDC-ACM]],
      )

      // ===== Интерфейс USB =====

      process(
        "hid",
        (-1.15, -4.65),
        4.4,
        3.2,
        [#text(weight: "bold")[#itl[USB HID]] \
          #itl[Rotation] \
          #itl[Position] \
          #itl[Buttons]],
      )
      process(
        "cdc",
        (-1.15, -9.3),
        4.4,
        1.5,
        [#text(weight: "bold")[#itl[USB CDC-ACM]] \
          виртуальный #itl[COM]-порт],
      )

      // ===== Алгоритм клиентской службы =====

      terminator("h1", (10.55, 10.9), 7.8, 1.0, [Запуск службы])
      process(
        "h2",
        (10.55, 9.65),
        8.0,
        1.15,
        [Открытие #itl[HID]-устройства \
          (#itl[VID] 0xC0DE, #itl[PID] 0xCAFE)],
      )
      process(
        "h3",
        (10.55, 8.35),
        8.0,
        1.15,
        [Запуск #itl[gRPC]-сервера \
          (#itl[UDS])],
      )
      process(
        "h4",
        (10.55, 7.05),
        8.0,
        1.15,
        [Открытие #itl[CDC-ACM] \
          для чтения журнала],
      )
      process(
        "h5",
        (10.55, -4.65),
        8.0,
        1.15,
        [Чтение #itl[HID]-отчёта],
      )
      process(
        "h6",
        (10.55, -5.9),
        8.0,
        1.15,
        [Разбор отчёта \
          по идентификатору],
      )
      process(
        "h7",
        (10.55, -7.15),
        8.0,
        1.15,
        [Публикация потоков \
          #itl[RawRotations] / #itl[RawPositions]],
      )
      process(
        "h8",
        (10.55, -8.75),
        8.0,
        1.2,
        [Применение в #itl[Blender] \
          и приложении контроля],
      )

      // Процедуры журнала в клиентской службе
      process(
        "hlog",
        (16.5, -6.8),
        3.4,
        1.4,
        [#itl[WatchLogs] / \
          #itl[LastLog] \
          (#itl[gRPC])],
      )

      // ===== Связи основного алгоритма устройства =====

      arrow("d1.south", "d2.north")
      arrow("d2.south", "d3.north")
      arrow("d3.south", "d4.north")
      arrow("d4.south", (-11.0, 6.35))
      arrow((-11.0, 4.75), "cal.north")
      arrow("cal.south", "d5.north")
      arrow("d5.south", (-11.0, 1.75))
      arrow((-11.0, 0.15), "d7.north")
      arrow("d7.south", "d8.north")
      arrow("d8.south", "d9.north")
      arrow("d9.south", "d10.north")
      arrow("d10.south", (-11.0, -5.55))
      arrow((-11.0, -7.15), (-11.0, -7.35))
      arrow((-11.0, -8.95), "d13.north")

      // Ветвь «да» калибровки
      edge-label((-10.35, 4.75), [да])

      // Ветвь «нет» калибровки: возврат к опросу датчиков
      line(
        (-14.3, 5.55),
        (-15.5, 5.55),
        (-15.5, 2.55),
        "d5.west",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      edge-label((-14.95, 5.9), [нет])

      // Ветвь «нет» проверки измерения: запись ошибки и повторный опрос
      arrow((-14.3, 0.95), "err.east")
      edge-label((-14.55, 1.25), [нет])
      line(
        "err.north",
        (-16.8, 2.55),
        "d5.west",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )

      // Ветвь «да» проверки кнопки: отчёт Buttons
      arrow((-14.3, -6.35), "btn.east")
      edge-label((-14.55, -6.05), [да])
      line(
        "btn.south",
        (-16.8, -8.15),
        (-14.3, -8.15),
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )

      // Ветвь «нет» продолжения работы: завершение
      edge-label((-10.45, -9.55), [нет])

      // Ветвь «да» продолжения работы: возврат к опросу датчиков
      line(
        (-7.7, -8.15),
        (-5.4, -8.15),
        (-5.4, 2.55),
        "d5.east",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      edge-label((-6.6, -7.8), [да])

      // Передача HID-отчёта устройством
      arrow("d10.east", "hid.west")
      edge-label((-6.3, -4.3), [#itl[HID]-отчёт])

      // Передача HID-отчёта клиентской службе
      arrow("hid.east", "h5.west")
      edge-label((3.75, -4.3), [#itl[HID]-отчёт])

      // Фоновая задача журналирования: устройство → CDC-ACM
      line(
        "log.east",
        (-3.4, -11.8),
        (-3.4, -9.3),
        "cdc.west",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      // ===== Связи основного алгоритма службы =====

      arrow("h1.south", "h2.north")
      arrow("h2.south", "h3.north")
      arrow("h3.south", "h4.north")
      arrow("h4.south", (10.55, -4.075))
      edge-label((10.55, 0.8), [основной цикл])
      arrow((10.55, -5.225), "h5.north")
      arrow("h5.south", "h6.north")
      arrow("h6.south", "h7.north")
      arrow("h7.south", "h8.north")

      // Возврат к чтению следующего отчёта
      line(
        "h8.east",
        (18.5, -8.75),
        (18.5, -4.65),
        "h5.east",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )

      // Журнал: CDC-ACM → процедуры WatchLogs / LastLog
      line(
        "cdc.east",
        (1.1, -9.3),
        (1.1, -8.0),
        (16.5, -8.0),
        "hlog.south",
        stroke: (paint: black, thickness: 0.9pt),
        mark: (end: ">", fill: black, scale: 1.0),
      )
      edge-label((4.0, -7.65), [журнал #itl[defmt]])
    }),
  )
]
