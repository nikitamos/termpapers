#import "@preview/cetz:0.5.3": canvas, draw, matrix
#import draw: circle, content, line, on-xy, on-xz, on-zy as on-yz, set-style

// #set page(width: auto, height: auto, margin: 10pt, fill: none)
// #set text(size: 11pt)

#canvas(length: 1cm, {
  import draw: *

  // --- параметры сцены ---
  let R = 15 // радиус шара
  let d = 3 // диаметр магнита
  let h = 6 // высота магнита
  let offset = 10 // расстояние центров боковых магнитов от центра шара

  // --- камера (изометрия) ---
  let azim = 35deg
  let elev = 25deg
  let project((x, y, z)) = (
    x * calc.cos(azim) - y * calc.sin(azim),
    (x * calc.sin(azim) + y * calc.cos(azim)) * calc.sin(elev) + z * calc.cos(elev),
  )
  let depth((x, y, z)) = (
    (x * calc.sin(azim) + y * calc.cos(azim)) * calc.cos(elev) - z * calc.sin(elev)
  )

  // --- сфера: полупрозрачный круг + параллели ---
  circle((0, 0), radius: R, fill: gray.transparentize(90%), stroke: gray + 0.4pt)

  for i in range(0, 6) {
    // phi = 0, 30, 60, 90, 120, 150
    let phi = i * 30
    let z = R * calc.cos(phi * 1deg)
    let r = R * calc.sin(phi * 1deg)
    if r > 0.1 {
      let pts = ()
      for j in range(0, 37) {
        // theta = 0, 10, ..., 360
        let theta = j * 10
        let x = r * calc.cos(theta * 1deg)
        let y = r * calc.sin(theta * 1deg)
        pts.push(project((x, y, z)))
      }
      line(..pts, stroke: gray.transparentize(60%) + 0.3pt)
    }
  }

  // --- центральный магнит (ось Z) ---
  let r_m = d / 2

  // Два силуэтных угла: -azim и 180° - azim
  let z_sil = (-azim, 180deg - azim)

  // нижний торец (z = -h/2)
  let bottom_pts = ()
  for i in range(0, 25) {
    // theta = 0, 15, ..., 360
    let theta = i * 15
    let x = r_m * calc.cos(theta * 1deg)
    let y = r_m * calc.sin(theta * 1deg)
    bottom_pts.push(project((x, y, -h / 2)))
  }
  line(..bottom_pts, stroke: black + 0.6pt, fill: blue.transparentize(70%))
  //
  // верхний торец (z = +h/2)
  let top_pts = ()
  for i in range(0, 25) {
    let theta = i * 15
    let x = r_m * calc.cos(theta * 1deg)
    let y = r_m * calc.sin(theta * 1deg)
    top_pts.push(project((x, y, h / 2)))
  }
  line(..top_pts, stroke: black + 0.6pt, fill: red.transparentize(70%))

  // два силуэтных ребра
  for theta in z_sil {
    let x = r_m * calc.cos(theta)
    let y = r_m * calc.sin(theta)
    line(project((x, y, -h / 2)), project((x, y, h / 2)), stroke: black + 0.5pt)
  }

  // --- боковые магниты (оси Y, центры на оси X) ---
  // Силуэтный угол: theta = atan( tan(elev) / sin(azim) )
  let y_sil_1 = calc.atan(calc.sin(elev) / (calc.cos(elev) * calc.sin(azim)))
  let y_sil = (y_sil_1, y_sil_1 + 180deg)

  for sign in (-1, 1) {
    let cx = sign * offset

    // нижний торец (y = -h/2)
    let bottom = ()
    for i in range(0, 25) {
      let theta = i * 15
      let z = r_m * calc.cos(theta * 1deg)
      let x_local = r_m * calc.sin(theta * 1deg)
      bottom.push(project((cx + x_local, -h / 2, z)))
    }
    line(..bottom, stroke: black + 0.6pt, fill: blue.transparentize(70%))

    // верхний торец (y = +h/2)
    let top = ()
    for i in range(0, 25) {
      let theta = i * 15
      let z = r_m * calc.cos(theta * 1deg)
      let x_local = r_m * calc.sin(theta * 1deg)
      top.push(project((cx + x_local, h / 2, z)))
    }
    line(..top, stroke: black + 0.6pt, fill: red.transparentize(70%))

    // два силуэтных ребра
    for theta in y_sil {
      let z = r_m * calc.cos(theta)
      let x_local = r_m * calc.sin(theta)
      line(project((cx + x_local, -h / 2, z)), project((cx + x_local, h / 2, z)), stroke: black + 0.5pt)
    }
  }

  // --- подписи (опционально) ---
  // content((rel: (0, -R-1cm), to: (0,0)), [Шар радиуса 15])
})
