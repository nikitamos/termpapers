// Функциональная схема аппаратно-программной системы
// пространственного манипулятора.
// Оформление графического материала по СТП БГУИР 01-2024.

#import "../bsuir_typst/lib/stp2024.typ"
#import "@preview/cetz:0.3.4": canvas, draw
#import draw: *

#let main-table-conf = (
  documents: (
    (section-title: "Текстовые документы"),
    (
      code: "ГУИР КП 6-05-0612-02 018 ПЗ",
      name-lines: ("Пояснительная записка",),
      note: "24 c.", // TODO: Update page count
    ),
    (section-title: "Графические документы"),
    (
      code: "ГУИР.453501.018.01",
      name-lines: (
        "Функциональная схема",
        "алгоритма, реализующего",
        "программное средство",
      ),
      note: "Формат А4",
    ),
    (
      code: "ГУИР.453501.018.02",
      name-lines: (
        "Блок схема алгоритма,",
        "реализующего программное",
        "средство",
      ),
      note: "Формат А3",
    ),
    (
      code: "ГУИР.453501.018.01 ПЛ", // TODO: надо ли здесь ПЛ если это по сути чертеж
      name-lines: (
        "Принципиальная схема",
        "модуля ориентации",
      ),
      note: "Формат А3",
    ),
    (
      code: "ГУИР.453501.018.02 ПЛ",
      name-lines: (
        "UML-диаграмма",
        "последовательности",
      ),
      note: "Формат А4",
    ),
  ),
)

#let left-table-conf = (
  left-doc-number: "ГУИР.ГУИР.453501.018 ПЗ",
)

#let footer-table-conf = (
  doc-number: "ГУИР КП 6-05-0612-02 018 ПЗ",
  title: (
    "Устройство ввода пространственной",
    "информации на базе STM32.",
    "Модуль ориентации и",
    "протокол передачи данных",
  ),
  doc-type: "Ведомость курсового проекта",
  developer: "Москалёв",
  reviewer: "Калиновская",
  norm-control: "Калиновская",
  approver: "Марков",
  lit: "Т",
  current-page: "25",
  total-pages: "24",
  department: "Кафедра информатики",
  group: "453501",
)

#stp2024.list_of_documents(
  main-table-config: main-table-conf,
  left-table-config: left-table-conf,
  footer-table-config: footer-table-conf,
)
