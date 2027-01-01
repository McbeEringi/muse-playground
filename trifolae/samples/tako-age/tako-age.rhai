// 凧揚げ (tako-age) — 元日の空に、日の丸凧とリボンのしっぽ
// カメラは +X+Y 対角から見るので、凧の面をその方向へ向ける
// 凧本体: 菱形 polygon を薄く押し出し、白地に朱の日の丸と金の輪、上下は朱の三角
let kite = smoothness(0.4, || {
    polygon([[0, 40], [27, 6], [0, -44], [-27, 6]]).linear_extrude(1.4)
        .color("#f7f3e8").opacity(0.96) +
    polygon([[0, 40], [9.5, 27], [-9.5, 27]]).linear_extrude(2.0).moveZ(0.6)
        .color("#d93a2b") +
    polygon([[0, -44], [8.5, -31], [-8.5, -31]]).linear_extrude(2.0).moveZ(0.6)
        .color("#d93a2b") +
    circle(11).move([0, 7]).linear_extrude(2.2).moveZ(0.7).color("#d93a2b") +
    torus(14.5).offset(1.5).move([0, 7, 0.8]).color("#e0a83c") +
    // 竹の骨: 縦横の line を膨らませて押し出し、表裏に少し出す
    line(#{a: [0, 39], b: [0, -43]}).offset(1.1).linear_extrude(2.6).moveZ(0.5)
        .color("#b98a4e") +
    line(#{a: [-26, 6], b: [26, 6]}).offset(1.1).linear_extrude(2.6).moveZ(0.5)
        .color("#c79a5b")
}).scale(1.22).rotateX(1.5708).rotateZ(2.3562).moveZ(69);
// しっぽ: 凧の下端からうねる糸に、赤・金・青緑のリボンを交互に
let tail = smoothness(1.0, || {
    line(#{a: [0, 0, 17], b: [-7, 7, 5], ra: 0.7, rb: 0.7}) +
    line(#{a: [-7, 7, 5], b: [5.7, -5.7, -7], ra: 0.7, rb: 0.7}) +
    line(#{a: [5.7, -5.7, -7], b: [-6.4, 6.4, -19], ra: 0.7, rb: 0.7}) +
    line(#{a: [-6.4, 6.4, -19], b: [4.2, -4.2, -31], ra: 0.7, rb: 0.6})
}).color("#5a4a3a") +
    sphere(4.2).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([-9.5, 9.5, 5]).color("#d93a2b") +
    sphere(4.2).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([-4.5, 4.5, 5]).color("#e2543e") +
    sphere(4.0).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([3.2, -3.2, -7]).color("#e0a83c") +
    sphere(4.0).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([8.2, -8.2, -7]).color("#eebd6b") +
    sphere(3.8).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([-8.9, 8.9, -19]).color("#2e8f86") +
    sphere(3.8).scale([1, 0.45, 0.65]).rotateZ(2.3562).move([-3.9, 3.9, -19]).color("#3aa79b");
// 糸と糸巻き: 凧の中心から右下の糸巻きへ
let string = line(#{a: [3.4, 3.4, 67], b: [-15, 15, -10], ra: 0.55, rb: 0.55})
        .color("#e8e2d4") +
    cylinder(5.5, 10, 1.5).rotateX(0.9).move([-17, 17, -14]).color("#b98a4e") +
    torus(5.2).offset(1.8).rotateX(0.9).move([-17, 17, -14]).color("#d93a2b");
// 雪の丘と松: 足元に小さく
let ground = sphere(36).scale([1, 1, 0.3]).move([-2, -2, -38]).color("#eef3f7") +
    sphere(22).scale([1, 1, 0.3]).move([20, -20, -32]).color("#e2ebf2");
let pine = cylinder(2.2, 10).move([18, -18, -22]).color("#6b4a2f") +
    cone(#{r1: 11, r2: 2, h: 14, round: 2}).move([18, -18, -12]).color("#2f6b4f") +
    cone(#{r1: 8, r2: 1.5, h: 11, round: 2}).move([18, -18, -3]).color("#37805e") +
    sphere(7).scale([1, 1, 0.35]).move([18, -18, -6]).color("#f4f8fb");
// 雲: 半透明の白い球をふわりと
let clouds = sphere(7.5).scale([1.4, 1, 0.55]).move([-30, 3, 102]).color("#ffffff").opacity(0.35) +
    sphere(6).scale([1.3, 1, 0.55]).move([-24, 10, 107]).color("#ffffff").opacity(0.28) +
    sphere(7).scale([1.4, 1, 0.55]).move([28, -15, 94]).color("#ffffff").opacity(0.3);
kite + tail + string + ground + pine + clouds
