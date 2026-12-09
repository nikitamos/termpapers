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
  title: ("UML-диаграмма",),
  doc-type: "последовательности",
  developer: "Москалёв",
  reviewer: "Калиновская",
  norm-control: "Калиновская",
  approver: "Марков",
  lit: "Т",
  current-page: "",
  total-pages: "1",
  department-group: "Кафедра информатики, гр. 453501",
)

#page(margin: (top: 5mm, left: 20mm, right: 5mm, bottom: 5mm))[
  #image("sequence.svg")
]
#stp2024.frame(paper: "a4", flipped: false, type: "а", stroke: 0pt, config: conf, font: "GOST type B")[

]
