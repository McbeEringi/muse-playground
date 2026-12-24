// クリスマスケーキ (christmas cake) — いちごのショートケーキにろうそく1本
// 皿とケーキ本体: 白い円柱 + 金の縁 + ピンクのリボン帯
let base = cylinder(43, 5, 2).moveZ(2.5).color("#f4f1ea") +
    torus(41.5).offset(1.6).moveZ(5).color("#d9a441") +
    cylinder(34, 28, 3).moveZ(19).color("#fff6ea") +
    cylinder(34.6, 6, 2.5).moveZ(34).color("#ffffff") +
    torus(33.8).offset(2.2).scale([1, 1, 1.6]).moveZ(11).color("#ff9fb6");
// 上縁から垂れるクリームのしずく
let drips = smoothness(2.5, || {
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([32.4, 8.7, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([23.7, 23.7, 29.0]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([8.7, 32.4, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-8.7, 32.4, 29.0]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-23.7, 23.7, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-32.4, 8.7, 29.0]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-32.4, -8.7, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-23.7, -23.7, 29.0]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([-8.7, -32.4, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([8.7, -32.4, 29.0]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([23.7, -23.7, 31.5]) +
    sphere(4.2).scale([0.75, 0.75, 1.25]).move([32.4, -8.7, 29.0])
}).color("#ffffff");
// 上面のクリーム絞り (球+先っぽを smoothness で)
let dollops = smoothness(3, || {
    sphere(7).scale([1, 1, 0.75]).move([25.0, 0.0, 38]) + sphere(3.4).move([25.0, 0.0, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([17.7, 17.7, 38]) + sphere(3.4).move([17.7, 17.7, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([0.0, 25.0, 38]) + sphere(3.4).move([0.0, 25.0, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([-17.7, 17.7, 38]) + sphere(3.4).move([-17.7, 17.7, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([-25.0, 0.0, 38]) + sphere(3.4).move([-25.0, 0.0, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([-17.7, -17.7, 38]) + sphere(3.4).move([-17.7, -17.7, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([-0.0, -25.0, 38]) + sphere(3.4).move([-0.0, -25.0, 43.5]) +
    sphere(7).scale([1, 1, 0.75]).move([17.7, -17.7, 38]) + sphere(3.4).move([17.7, -17.7, 43.5])
}).color("#ffffff");
// いちご前半: 球+下向き円錐、へたは緑のつぶし球、種は白い小球
let berries1 =
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([19.9, 11.5, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([19.9, 11.5, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(-0.70).move([22.4, 9.4, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(0.52).move([22.7, 13.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(1.75).move([19.4, 14.7, 51]).color("#3e9e5f") +
    sphere(0.8).move([23.0, 15.7, 47]).color("#ffe9ec") +
    sphere(0.8).move([25.0, 12.5, 43.5]).color("#ffe9ec") +
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([0.0, 23.0, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([0.0, 23.0, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(0.35).move([3.0, 24.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(1.57).move([0.0, 26.2, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(2.79).move([-3.0, 24.1, 51]).color("#3e9e5f") +
    sphere(0.8).move([-2.1, 27.8, 47]).color("#ffe9ec") +
    sphere(0.8).move([1.7, 27.9, 43.5]).color("#ffe9ec") +
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([-19.9, 11.5, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([-19.9, 11.5, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(1.40).move([-19.4, 14.7, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(2.62).move([-22.7, 13.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(3.84).move([-22.4, 9.4, 51]).color("#3e9e5f") +
    sphere(0.8).move([-25.1, 12.1, 47]).color("#ffe9ec") +
    sphere(0.8).move([-23.3, 15.4, 43.5]).color("#ffe9ec");
// いちご後半: 球+下向き円錐、へたは緑のつぶし球、種は白い小球
let berries2 =
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([-19.9, -11.5, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([-19.9, -11.5, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(2.44).move([-22.4, -9.4, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(3.67).move([-22.7, -13.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(4.89).move([-19.4, -14.7, 51]).color("#3e9e5f") +
    sphere(0.8).move([-23.0, -15.7, 47]).color("#ffe9ec") +
    sphere(0.8).move([-25.0, -12.5, 43.5]).color("#ffe9ec") +
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([-0.0, -23.0, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([-0.0, -23.0, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(3.49).move([-3.0, -24.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(4.71).move([-0.0, -26.2, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(5.93).move([3.0, -24.1, 51]).color("#3e9e5f") +
    sphere(0.8).move([2.1, -27.8, 47]).color("#ffe9ec") +
    sphere(0.8).move([-1.7, -27.9, 43.5]).color("#ffe9ec") +
    smoothness(2, || { sphere(6).scale([1, 1, 1.1]).move([19.9, -11.5, 45]) + cone(#{r1: 1.2, r2: 5.2, h: 10}).move([19.9, -11.5, 40.5]) }).color("#e83a4e") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(4.54).move([19.4, -14.7, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(5.76).move([22.7, -13.1, 51]).color("#3e9e5f") +
    sphere(3).scale([1.15, 0.55, 0.35]).rotateZ(6.98).move([22.4, -9.4, 51]).color("#3e9e5f") +
    sphere(0.8).move([25.1, -12.1, 47]).color("#ffe9ec") +
    sphere(0.8).move([23.3, -15.4, 43.5]).color("#ffe9ec");
// ひいらぎとろうそく: 緑の葉+赤い実、白い円柱+ピンクの縞+半透明の炎
let candle = sphere(5).scale([1.4, 0.55, 0.3]).rotateZ(0.78).move([12, 12, 38.5]).color("#2e7d5b") +
    sphere(5).scale([1.4, 0.55, 0.3]).rotateZ(2.35).move([10, 14.5, 38.5]).color("#359268") +
    sphere(2.4).move([14.5, 14.5, 40]).color("#d92b3a") +
    sphere(2).move([11.5, 16.5, 39.8]).color("#d92b3a") +
    cylinder(4, 24, 1).moveZ(48).color("#fffdf5") +
    torus(4).offset(1.1).scale([1, 1, 0.7]).moveZ(42).color("#ff7d9c") +
    torus(4).offset(1.1).scale([1, 1, 0.7]).moveZ(48).color("#ff7d9c") +
    torus(4).offset(1.1).scale([1, 1, 0.7]).moveZ(54).color("#ff7d9c") +
    line(#{a: [0, 0, 59], b: [0.8, 0.8, 62.5], ra: 0.8, rb: 0.6}).color("#5b4232") +
    sphere(4).scale([0.72, 0.72, 1.45]).move([1.2, 1.2, 67]).color("#ff9a3c").opacity(0.85) +
    sphere(2.2).scale([0.7, 0.7, 1.4]).move([1.2, 1.2, 65.5]).color("#ffd94d").opacity(0.9);
// 顔 (正面 = +X+Y 対角方向) と半透明のきらめき
let face = sphere(2.2).move([25.5, 17, 22]).color("#3a2e2e") +
    sphere(2.2).move([17, 25.5, 22]).color("#3a2e2e") +
    sphere(2.8).scale([1, 1, 0.7]).move([29.5, 13.5, 18]).color("#ffb3c2").opacity(0.9) +
    sphere(2.8).scale([1, 1, 0.7]).move([13.5, 29.5, 18]).color("#ffb3c2").opacity(0.9) +
    sphere(1.6).move([-34, 10, 62]).color("#ffe9a3").opacity(0.8) +
    sphere(1.3).move([30, -20, 70]).color("#ffe9a3").opacity(0.8) +
    sphere(1.4).move([-14, -36, 55]).color("#ffffff").opacity(0.8);
base + drips + dollops + berries1 + berries2 + candle + face
