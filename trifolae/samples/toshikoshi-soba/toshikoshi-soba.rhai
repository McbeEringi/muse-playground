// 年越しそば (toshikoshi-soba) — 大晦日の一杯。箸で持ち上げた麺と湯気、海老天とかまぼこ
// カメラは +X+Y 対角から見るので、正面はその方向
// お盆: 黒い丸盆に朱の縁
let tray = cylinder(50, 4, 1.5).moveZ(2).color("#1f1a17") +
    torus(48).offset(2.2).moveZ(4).color("#a83c30") +
    cylinder(43, 1.2).moveZ(4.4).color("#241c16");
// 器: 藍色の丼（高台 + 円錐台 + 縁の torus）、白い水玉模様
let bowl = cylinder(19, 7, 2).moveZ(7.5).color("#27436b") +
    cone(#{r1: 21, r2: 43, h: 30, round: 3}).moveZ(26).color("#2f4f7d") +
    torus(42.5).offset(3).moveZ(41).color("#3a5f8f") +
    sphere(3).scale([0.4, 1, 1]).move([35.5, 0, 30]).color("#eef2f5") +
    sphere(3).scale([1, 0.4, 1]).move([0, 35.5, 30]).color("#eef2f5") +
    sphere(2.6).scale([0.4, 1, 1]).move([30.5, 0, 21]).color("#eef2f5") +
    sphere(2.6).scale([1, 0.4, 1]).move([0, 30.5, 21]).color("#eef2f5");
// つゆと麺の山: 茶色のつゆの上に平たい球、torus の輪を重ねて麺らしく
let soup = cylinder(39, 3).moveZ(40).color("#5d3418") +
    sphere(32).scale([1, 1, 0.3]).moveZ(41).color("#a98f68");
let noodles = torus(16).offset(2.6).scale([1, 0.72, 1]).rotateZ(0.4).move([-4, -3, 49]).color("#96703f") +
    torus(12).offset(2.5).scale([0.75, 1, 1]).rotateZ(-0.5).move([7, 6, 50]).color("#a37c46") +
    torus(10).offset(2.4).scale([1, 0.7, 1]).rotateZ(1.1).move([-11, 9, 49.5]).color("#ab8650") +
    torus(8).offset(2.3).scale([0.8, 1, 1]).rotateZ(0.2).move([13, -10, 49]).color("#96703f") +
    torus(7).offset(2.2).move([-2, 1, 52]).color("#a37c46");
// 海老天: 曲げた太い line の衣に、朱いしっぽ
let shrimp = smoothness(3, || {
    line(#{a: [15, 0, 50], b: [25, -7, 58], ra: 6, rb: 6.5}) +
    line(#{a: [25, -7, 58], b: [33, -12, 56], ra: 6.5, rb: 5.5})
}).color("#c96a1e") +
    line(#{a: [33, -12, 56], b: [41, -17, 61], ra: 5, rb: 1.5}).color("#d9552c") +
    line(#{a: [33, -12, 56], b: [40, -21, 53], ra: 4.5, rb: 1.5}).color("#e06a35") +
    sphere(3.6).move([21, -5, 60]).color("#eebd6b") +
    sphere(3.2).move([30, -10, 60]).color("#eebd6b");
// かまぼこ: 白い半月スライスにピンクの渦（なると風）
let kamaboko = cylinder(11, 5, 2).rotateX(1.15).move([-17, 25, 47]).color("#f7f1e6") +
    torus(5).offset(1.9).rotateX(1.15).move([-17, 27.6, 48.8]).color("#f28ba8") +
    sphere(2.2).move([-17, 28.2, 49.4]).color("#f28ba8");
// ねぎ: 小さい緑の輪を散らす
let negi = torus(2.2).offset(1).move([18, 16, 44.5]).color("#5da65d") +
    torus(2).offset(1).move([-16, -18, 44.5]).color("#4e9e5f") +
    torus(2.2).offset(1).move([4, -22, 44.5]).color("#6cb56c") +
    torus(1.9).offset(0.95).move([-22, -4, 45]).color("#5da65d");
// 箸と持ち上げた麺: 箸先から麺が垂れて山につながる
let chopsticks = line(#{a: [26, 22, 84], b: [4, 3, 64], ra: 2.7, rb: 1.6}).color("#8a5a33") +
    line(#{a: [32, 16, 82], b: [9, 1, 63], ra: 2.7, rb: 1.6}).color("#7a4e2c");
let lifted = smoothness(1.2, || {
    line(#{a: [5, 2, 66], b: [2, 0, 56], ra: 2.2, rb: 2}) +
    line(#{a: [2, 0, 56], b: [4, 2, 50], ra: 2, rb: 2.2}) +
    line(#{a: [8, 1, 65], b: [9, -2, 55], ra: 2, rb: 1.9}) +
    line(#{a: [9, -2, 55], b: [7, 1, 50], ra: 1.9, rb: 2.1}) +
    line(#{a: [6, 4, 66], b: [5, 6, 57], ra: 1.8, rb: 1.8}) +
    line(#{a: [5, 6, 57], b: [3, 5, 50.5], ra: 1.8, rb: 2})
}).color("#ab8650") +
    sphere(6.5).scale([1, 1, 0.8]).move([6, 2, 64]).color("#96703f");
// 湯気: 半透明の白い球がふわり
let steam = sphere(4).scale([1, 1, 0.75]).move([-14, -8, 56]).color("#ffffff").opacity(0.18) +
    sphere(4.2).scale([1, 1, 0.75]).move([-18, -4, 62]).color("#cfd8dc").opacity(0.12) +
    sphere(5).scale([1, 1, 0.7]).move([-13, 0, 69]).color("#cfd8dc").opacity(0.08) +
    sphere(3.4).scale([1, 1, 0.75]).move([16, -16, 57]).color("#ffffff").opacity(0.15);
(tray + bowl + soup + noodles + shrimp + kamaboko + negi + chopsticks + lifted + steam).scale(1.45)
