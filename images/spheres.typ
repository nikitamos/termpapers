#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: auto, height: auto, margin: 20pt, fill: none)
#set text(size: 12pt, font: "New Computer Modern")

#canvas({
  import draw: *

  let R = 3
  let azim = 25deg
  let elev = 15deg

  // Ортографическая проекция (dx — горизонтальный сдвиг)
  let project((x, y, z), dx) = {
    let px = x * calc.cos(azim) - y * calc.sin(azim)
    let py = (x * calc.sin(azim) + y * calc.cos(azim)) * calc.sin(elev) + z * calc.cos(elev)
    (dx + px, py)
  }

  // Сферы расположены ближе друг к другу
  let left_dx = -1.6 * R
  let right_dx = 1.6 * R

  // Левая сфера
  let O1 = project((0,0,0), left_dx)
  let P1 = project((0,0,R), left_dx)   // верх
  let Q1 = project((0,0,-R), left_dx)  // низ

  // Правая сфера (P' внизу, Q' вверху)
  let O2 = project((0,0,0), right_dx)
  let P2 = project((0,0,-R), right_dx) // низ
  let Q2 = project((0,0,R), right_dx)  // верх

  // Контуры, экваторы и пунктирные оси
  for (O, P, Q, dx) in ((O1, P1, Q1, left_dx), (O2, P2, Q2, right_dx)) {
    circle(O, radius: R, fill: white, stroke: black + 1.2pt)
    
    // Экватор
    let eq = ()
    for i in range(0, 73) {
      let t = i * 5deg
      eq.push(project((R * calc.cos(t), R * calc.sin(t), 0), dx))
    }
    line(..eq, stroke: black + 1.2pt)
    
    // Ось
    line(P, Q, 
         stroke: (paint: black, thickness: 1.2pt, dash: "dashed"), 
         mark: (start: (end: ">", fill: black), end: (end: ">", fill: black)))
    
    // Точки
    circle(P, radius: 0.05, fill: black)
    circle(Q, radius: 0.05, fill: black)
    circle(O, radius: 0.05, fill: black)
  }

  // Векторы, лежащие на поверхности сферы (норма = R)
  let S = R / calc.sqrt(2)
  // Левая сфера: a и b ортогональны
  let a2d = project((-S, 0, S), left_dx)
  let b2d = project(( S, 0, S), left_dx)
  // Правая сфера: x и y ортогональны
  let x2d = project(( S, 0, -S), right_dx)
  let y2d = project((-S, 0, -S), right_dx)

  // Отрисовка векторов
  line(O1, a2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))
  line(O1, b2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))
  line(O2, x2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))
  line(O2, y2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))

  // --- Подписи (смещены от точек, чтобы не перекрывать их) ---
  // Левая сфера
  content((P1.at(0), P1.at(1) + 0.3), [P], anchor: "south")
  content((Q1.at(0), Q1.at(1) - 0.3), [Q], anchor: "north")
  content((O1.at(0) - 0.4, O1.at(1) - 0.4), [O], anchor: "north-east")
  
  content(((O1.at(0) + a2d.at(0)) / 2 - 0.3, (O1.at(1) + a2d.at(1)) / 2 + 0.2), [a])
  content(((O1.at(0) + b2d.at(0)) / 2 + 0.3, (O1.at(1) + b2d.at(1)) / 2 + 0.2), [b])

  // Правая сфера
  content((P2.at(0), P2.at(1) - 0.3), [P'], anchor: "north")
  content((Q2.at(0), Q2.at(1) + 0.3), [Q'], anchor: "south")
  content((O2.at(0), O2.at(1) + 0.3), [O'], anchor: "south")
  
  content(((O2.at(0) + x2d.at(0)) / 2 + 0.3, (O2.at(1) + x2d.at(1)) / 2 - 0.2), [x])
  content(((O2.at(0) + y2d.at(0)) / 2 - 0.3, (O2.at(1) + y2d.at(1)) / 2 - 0.2), [y])
})

// #import "@preview/cetz:0.5.3": canvas, draw

// #set page(width: auto, height: auto, margin: 20pt, fill: none)
// #set text(size: 12pt, font: "New Computer Modern")

// #canvas({
//   import draw: *

//   let R = 3
//   let azim = 25deg
//   let elev = 15deg

//   let project((x, y, z), dx) = {
//     let px = x * calc.cos(azim) - y * calc.sin(azim)
//     let py = (x * calc.sin(azim) + y * calc.cos(azim)) * calc.sin(elev) + z * calc.cos(elev)
//     (dx + px, py)
//   }

//   let left_dx = -2.8 * R
//   let right_dx = 2.8 * R

//   // Левая сфера
//   let O1 = project((0,0,0), left_dx)
//   let P1 = project((0,0,R), left_dx)
//   let Q1 = project((0,0,-R), left_dx)

//   // Правая сфера (P' внизу, Q' вверху)
//   let O2 = project((0,0,0), right_dx)
//   let P2 = project((0,0,-R), right_dx)
//   let Q2 = project((0,0,R), right_dx)

//   // Рисуем сферы, оси и полюса
//   for (O, P, Q, dx) in ((O1, P1, Q1, left_dx), (O2, P2, Q2, right_dx)) {
//     // Контур сферы
//     circle(O, radius: R, fill: white, stroke: black + 1.2pt)
    
//     // Экватор
//     let eq = ()
//     for i in range(0, 73) {
//       let t = i * 5deg
//       eq.push(project((R * calc.cos(t), R * calc.sin(t), 0), dx))
//     }
//     line(..eq, stroke: black + 1.2pt)
    
//     // Ось (пунктирная линия с двумя стрелками)
//     line(P, Q, 
//          stroke: (paint: black, thickness: 1.2pt, dash: "dashed"), 
//          mark: (start: (end: ">", fill: black), end: (end: ">", fill: black)))
    
//     // Точки на полюсах и в центре
//     circle(P, radius: 0.05, fill: black)
//     circle(Q, radius: 0.05, fill: black)
//     circle(O, radius: 0.05, fill: black)
//   }

//   // --- Векторы a и b (ортогональны) ---
//   // a = (-0.7, 0, 0.7), b = (0.7, 0, 0.7) -> скалярное произведение = 0
//   let a2d = project((-0.7, 0, 0.7), left_dx)
//   let b2d = project(( 0.7, 0, 0.7), left_dx)
//   line(O1, a2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))
//   line(O1, b2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))

//   // --- Векторы x и y (ортогональны) ---
//   // x = (0.7, 0, -0.7), y = (-0.7, 0, -0.7) -> скалярное произведение = 0
//   let x2d = project(( 0.7, 0, -0.7), right_dx)
//   let y2d = project((-0.7, 0, -0.7), right_dx)
//   line(O2, x2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))
//   line(O2, y2d, stroke: black + 1.2pt, mark: (end: ">", fill: black))

//   // --- Подписи ---
//   // Левая сфера
//   content(O1, [O], anchor: "south-east")
//   content(P1, [P], anchor: "south")
//   content(Q1, [Q], anchor: "north")
//   content(((O1.at(0) + a2d.at(0)) / 2 - 0.4, (O1.at(1) + a2d.at(1)) / 2 + 0.2), [a])
//   content(((O1.at(0) + b2d.at(0)) / 2 + 0.4, (O1.at(1) + b2d.at(1)) / 2 + 0.2), [b])

//   // Правая сфера
//   content(O2, [O'], anchor: "north")
//   content(P2, [P'], anchor: "north")
//   content(Q2, [Q'], anchor: "south")
//   content(((O2.at(0) + x2d.at(0)) / 2 + 0.4, (O2.at(1) + x2d.at(1)) / 2 - 0.2), [x])
//   content(((O2.at(0) + y2d.at(0)) / 2 - 0.4, (O2.at(1) + y2d.at(1)) / 2 - 0.2), [y])
// })