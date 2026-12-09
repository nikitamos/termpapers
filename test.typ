#import "@preview/cetz:0.5.3": canvas, draw, matrix
#import draw: circle, content, line, set-style, on-xy, on-xz, on-zy as on-yz

#set page(width: auto, height: auto, margin: 10pt, fill: none)
#set text(size: 11pt)

#canvas(length: 1cm, {
  import draw: *

  // --- параметры сцены ---
  let R = 15          // радиус шара
  let d = 3           // диаметр магнита
  let h = 6           // высота магнита
  let offset = 10     // расстояние центров боковых магнитов от центра шара

  // --- камера (изометрия, как в примерах CeTZ) ---
  let azim = 35deg
  let elev = 25deg
  let project((x, y, z)) = (
    x * calc.cos(azim) - y * calc.sin(azim),
    (x * calc.sin(azim) + y * calc.cos(azim)) * calc.sin(elev) + z * calc.cos(elev),
  )
  let depth((x, y, z)) = (
    (x * calc.sin(azim) + y * calc.cos(azim)) * calc.cos(elev) - z * calc.sin(elev)
  )

  // --- сфера: полупрозрачный круг + несколько «широт» для объёма ---
  // В ортографической проекции сфера — это круг.
  circle((0, 0), radius: R, fill: gray.transparentize(90%), stroke: gray + 0.4pt)

  // Меридианы и параллели (каркас) — рисуем только видимую половину.
  // Для простоты — несколько окружностей, проецируемых вручную.
  for phi in range(0, 180, step: 30) {
    // параллель на высоте z = R * cos(phi)
    let z = R * calc.cos(phi * 1deg)
    let r = R * calc.sin(phi * 1deg)
    if r > 0.1 {
      // аппроксимируем эллипс ломаной
      let pts = ()
      for theta in range(0, 361, step: 10) {
        let x = r * calc.cos(theta * 1deg)
        let y = r * calc.sin(theta * 1deg)
        pts.push(project((x, y, z)))
      }
      line(..pts, stroke: gray.transparentize(60%) + 0.3pt)
    }
  }

  // --- центральный магнит (ось Z) ---
  // Боковая поверхность: цилиндр, спроецированный в прямоугольник с эллипсами.
  // Рисуем как два эллипса и соединительные линии (упрощённо).
  let r_m = d / 2
  // нижний торец (z = -h/2)
  let bottom_pts = ()
  for theta in range(0, 361, step: 15) {
    let x = r_m * calc.cos(theta * 1deg)
    let y = r_m * calc.sin(theta * 1deg)
    bottom_pts.push(project((x, y, -h/2)))
  }
  line(..bottom_pts, stroke: black + 0.6pt, fill: blue.transparentize(70%))
  // верхний торец (z = h/2)
  let top_pts = ()
  for theta in range(0, 361, step: 15) {
    let x = r_m * calc.cos(theta * 1deg)
    let y = r_m * calc.sin(theta * 1deg)
    top_pts.push(project((x, y, h/2)))
  }
  line(..top_pts, stroke: black + 0.6pt, fill: red.transparentize(70%))
  // соединительные линии (образующие)
  for theta in (0, 90, 180, 270) {
    let x = r_m * calc.cos(theta * 1deg)
    let y = r_m * calc.sin(theta * 1deg)
    line(project((x, y, -h/2)), project((x, y, h/2)), stroke: black + 0.5pt)
  }

  // --- боковые магниты (оси Y, центры на оси X) ---
  for sign in (-1, 1) {
    let cx = sign * offset
    // нижний торец (y = -h/2 относительно центра магнита)
    let bottom = ()
    for theta in range(0, 361, step: 15) {
      let z = r_m * calc.cos(theta * 1deg)
      let x_local = r_m * calc.sin(theta * 1deg)
      bottom.push(project((cx + x_local, -h/2, z)))
    }
    line(..bottom, stroke: black + 0.6pt, fill: blue.transparentize(70%))
    // верхний торец (y = +h/2)
    let top = ()
    for theta in range(0, 361, step: 15) {
      let z = r_m * calc.cos(theta * 1deg)
      let x_local = r_m * calc.sin(theta * 1deg)
      top.push(project((cx + x_local, h/2, z)))
    }
    line(..top, stroke: black + 0.6pt, fill: red.transparentize(70%))
    // образующие
    for theta in (0, 90, 180, 270) {
      let z = r_m * calc.cos(theta * 1deg)
      let x_local = r_m * calc.sin(theta * 1deg)
      line(project((cx + x_local, -h/2, z)), project((cx + x_local, h/2, z)), stroke: black + 0.5pt)
    }
  }

  // --- подписи (опционально, чтобы не перегружать чертёж) ---
  // content((rel: (0, -R-1cm), to: (0,0)), [Шар радиуса 15])
})