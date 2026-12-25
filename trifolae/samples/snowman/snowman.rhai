// 雪だるま (snowman) — 赤いマフラーとシルクハット、にんじんの鼻
// カメラは +X+Y 対角から見るので、正面はその方向
// 雪の地面: 半透明ぎみの円盤 + 雪だまり
let ground = cylinder(36, 7, 3).moveZ(3.5).color("#e8f3ff").opacity(0.96) +
    sphere(10).scale([1, 1, 0.3]).move([-24, -12, 6]).color("#f6faff") +
    sphere(7).scale([1, 1, 0.3]).move([26, -14, 6]).color("#f6faff") +
    sphere(6).scale([1, 1, 0.3]).move([-10, 28, 6]).color("#f6faff") +
    // 足元の小さな雪玉
    sphere(5).move([24, 16, 9]).color("#ffffff") +
    sphere(3.6).move([29, 10, 7.5]).color("#ffffff");
// 体: 3段の球を smoothness でふわっとつなぐ
let body = smoothness(4, || {
    sphere(23).scale([1, 1, 0.95]).moveZ(24) +
    sphere(16.5).moveZ(50) +
    sphere(12.5).moveZ(73)
}).color("#ffffff");
// マフラー: 首の torus + 前に垂れる端 + 白い縞
let scarf = torus(11.5).offset(3.8).moveZ(64).color("#d94f5c") +
    smoothness(2, || {
        line(#{a: [1.5, 11, 63], b: [3.5, 14.5, 48], ra: 3.7, rb: 3.2}) +
        sphere(3.4).move([3.5, 14.5, 47])
    }).color("#d94f5c") +
    torus(3.4).offset(0.9).rotateX(0.16).move([3.2, 14, 52]).color("#ffe9ec");
// シルクハット: つば + 筒 + 赤い帯、少し傾ける
let hat = (cylinder(15, 3, 1.2).color("#2b3448") +
    cylinder(10.5, 14, 1.5).moveZ(8).color("#2b3448") +
    cylinder(11, 4, 1).moveZ(3).color("#d94f5c"))
    .rotate([0.13, -0.13, 0]).move([-1, -1, 84]);
// 枝の腕: テーパー付き line + 指の小枝
let arms = line(#{a: [-10, 10, 54], b: [-25, 25, 67], ra: 2.1, rb: 1.2}).color("#7a5230") +
    line(#{a: [-23, 23, 65], b: [-29, 27, 72], ra: 0.9, rb: 0.5}).color("#7a5230") +
    line(#{a: [-23.5, 23.5, 65.5], b: [-26, 30, 70], ra: 0.9, rb: 0.5}).color("#7a5230") +
    line(#{a: [10, -10, 54], b: [25, -25, 65], ra: 2.1, rb: 1.2}).color("#7a5230") +
    line(#{a: [23, -23, 63], b: [29, -27, 70], ra: 0.9, rb: 0.5}).color("#7a5230") +
    line(#{a: [23.5, -23.5, 63.5], b: [30, -24, 68], ra: 0.9, rb: 0.5}).color("#7a5230");
// 顔とボタン (正面 = +X+Y 対角方向): 目・にんじん鼻・口・ほっぺ
let face = sphere(1.9).move([4.3, 11.3, 76]).color("#26262e") +
    sphere(1.9).move([11.3, 4.3, 76]).color("#26262e") +
    sphere(0.6).move([4.9, 11.9, 76.7]).color("#ffffff") +
    sphere(0.6).move([11.9, 4.9, 76.7]).color("#ffffff") +
    line(#{a: [7.4, 7.4, 72], b: [18.5, 18.5, 70.5], ra: 3.4, rb: 0.6}).color("#f08a2e") +
    sphere(0.9).move([4.2, 11.2, 69.8]).color("#26262e") +
    sphere(0.9).move([6.2, 9.2, 68.8]).color("#26262e") +
    sphere(0.9).move([8.5, 8.5, 68.5]).color("#26262e") +
    sphere(0.9).move([9.2, 6.2, 68.8]).color("#26262e") +
    sphere(0.9).move([11.2, 4.2, 69.8]).color("#26262e") +
    sphere(2.7).scale([1, 1, 0.7]).move([3.6, 13, 70.5]).color("#ff9fb6").opacity(0.9) +
    sphere(2.7).scale([1, 1, 0.7]).move([13, 3.6, 70.5]).color("#ff9fb6").opacity(0.9) +
    sphere(2).move([11.2, 11.2, 55]).color("#26262e") +
    sphere(2).move([11.6, 11.6, 46]).color("#26262e");
// 舞う雪: 半透明の小球
let snow = sphere(1.7).move([-30, 8, 78]).color("#ffffff").opacity(0.85) +
    sphere(1.3).move([28, -18, 86]).color("#ffffff").opacity(0.85) +
    sphere(1.5).move([-16, -30, 62]).color("#dff1ff").opacity(0.8) +
    sphere(1.2).move([32, 14, 58]).color("#ffffff").opacity(0.85) +
    sphere(1.4).move([-34, -6, 44]).color("#dff1ff").opacity(0.8) +
    sphere(1.1).move([14, 32, 92]).color("#ffffff").opacity(0.85);
ground + body + scarf + hat + arms + face + snow
