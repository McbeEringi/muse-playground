// 門松 (kadomatsu) — 竹3本に松・梅・南天、藁巻きの土台はほっこり顔
// カメラは +X+Y 対角から見るので、正面はその方向、左右は (1,-1) 方向
// 竹: 上部は円柱と回した小さい直方体の交差で斜め切り（そぎ）にし、下部は通常の円柱で補う
// （大きい直方体だと境界に含まれてカメラが引いてしまうため）。切り口にはクリーム色の楕円を貼る
let bamboo_center = (cylinder(11, 36).move([-9, -9, 54]) +
    cylinder(11, 90).move([-9, -9, 81])
    * cube([40, 40, 40]).rotateY(0.55).move([-9, -9, 112 - 23.4])).color("#4e9e5f") +
    sphere(9).scale([1, 1, 0.16]).rotateY(0.55).move([-9, -9, 112.3]).color("#f3e9c8") +
    torus(10.9).offset(1.3).move([-9, -9, 60]).color("#cfe3a8") +
    torus(10.9).offset(1.3).move([-9, -9, 88]).color("#cfe3a8") +
    line(#{a: [-1.9, -1.9, 48], b: [-1.9, -1.9, 100], ra: 1.7, rb: 1.7}).color("#7cc78d").opacity(0.7);
let bamboo_right = (cylinder(9.5, 26).move([16, -16, 49]) +
    cylinder(9.5, 76).move([16, -16, 74])
    * cube([36, 36, 36]).rotateY(0.55).move([16, -16, 98 - 21.1])).color("#57ab68") +
    sphere(7.8).scale([1, 1, 0.16]).rotateY(0.55).move([16, -16, 98.3]).color("#f3e9c8") +
    torus(9.4).offset(1.2).move([16, -16, 58]).color("#cfe3a8") +
    torus(9.4).offset(1.2).move([16, -16, 80]).color("#cfe3a8") +
    line(#{a: [22.1, -9.9, 48], b: [22.1, -9.9, 88], ra: 1.5, rb: 1.5}).color("#8fd49b").opacity(0.7);
let bamboo_left = (cylinder(9.5, 18).move([-16, 16, 45]) +
    cylinder(9.5, 68).move([-16, 16, 70])
    * cube([36, 36, 36]).rotateY(0.55).move([-16, 16, 90 - 21.1])).color("#3f8f52") +
    sphere(7.8).scale([1, 1, 0.16]).rotateY(0.55).move([-16, 16, 90.3]).color("#f3e9c8") +
    torus(9.4).offset(1.2).move([-16, 16, 56]).color("#cfe3a8") +
    torus(9.4).offset(1.2).move([-16, 16, 74]).color("#cfe3a8") +
    line(#{a: [-9.9, 22.1, 48], b: [-9.9, 22.1, 80], ra: 1.5, rb: 1.5}).color("#6fbf7d").opacity(0.7);
// 梅の枝: 左右に伸ばしてピンクと白の花
let plum = smoothness(1.5, || {
    line(#{a: [-18, 8, 42], b: [-36, 24, 80], ra: 2.6, rb: 1.3}) +
    line(#{a: [20, -16, 44], b: [38, -28, 68], ra: 2.4, rb: 1.2})
}).color("#6b4a35") +
    sphere(6.2).scale([1, 1, 0.7]).move([-36, 24, 83]).color("#f6a8c1") +
    sphere(5.0).scale([1, 1, 0.7]).move([-29, 19, 68]).color("#f9c3d4") +
    sphere(4.6).scale([1, 1, 0.7]).move([-38, 15, 70]).color("#fff3f6") +
    sphere(5.8).scale([1, 1, 0.7]).move([38, -28, 71]).color("#fff3f6") +
    sphere(4.8).scale([1, 1, 0.7]).move([31, -22, 58]).color("#f6a8c1") +
    sphere(2.0).move([-36, 24, 87]).color("#fff3f6") +
    sphere(1.9).move([38, -28, 75]).color("#f2c14e");
// 土台: 木の台 + 藁巻きの円柱 + 縄の輪2本 + 上端のしめ縄、藁の縦筋
let base = cube([104, 104, 5], 2).moveZ(2.5).color("#a97c50") +
    cube([90, 90, 2], 1).moveZ(6).color("#d63a2f") +
    cylinder(42, 4, 1.5).moveZ(8).color("#c49a68") +
    cylinder(37, 38, 2).moveZ(23).color("#dcbd76") +
    cylinder(33, 4).moveZ(42).color("#5d4630") +
    torus(37.2).offset(1.8).moveZ(10).color("#8a6b42") +
    torus(37.2).offset(1.8).moveZ(36).color("#8a6b42") +
    torus(37.4).offset(2.4).moveZ(41.5).color("#d63a2f") +
    line(#{a: [33.8, 15.7, 6], b: [33.8, 15.7, 40], ra: 1.1, rb: 1.1}).color("#c9a45c") +
    line(#{a: [15.7, 33.8, 6], b: [15.7, 33.8, 40], ra: 1.1, rb: 1.1}).color("#c9a45c") +
    line(#{a: [37.1, 3.2, 6], b: [37.1, 3.2, 40], ra: 1.1, rb: 1.1}).color("#c9a45c") +
    line(#{a: [3.2, 37.1, 6], b: [3.2, 37.1, 40], ra: 1.1, rb: 1.1}).color("#c9a45c");
// 松: 土台の上ふちをぐるっと、ふわふわの平たい球 + 針葉の小枝（正面中央は結び用に空ける）
let pine = smoothness(3, || {
    sphere(12).scale([1, 1, 0.55]).move([29, 7, 46]) +
    sphere(12).scale([1, 1, 0.55]).move([7, 29, 46]) +
    sphere(12).scale([1, 1, 0.55]).move([32, -8, 45]) +
    sphere(12).scale([1, 1, 0.55]).move([-8, 32, 45]) +
    sphere(11).scale([1, 1, 0.55]).move([27, -24, 44]) +
    sphere(11).scale([1, 1, 0.55]).move([-24, 27, 44]) +
    sphere(10).scale([1, 1, 0.55]).move([-28, -14, 45]) +
    sphere(10).scale([1, 1, 0.55]).move([-14, -28, 45])
}).color("#2f7d4f") +
    smoothness(1.2, || {
        line(#{a: [24, 6, 48], b: [40, 2, 58], ra: 2.4, rb: 0.6}) +
        line(#{a: [6, 24, 48], b: [2, 40, 58], ra: 2.4, rb: 0.6}) +
        line(#{a: [22, -18, 46], b: [36, -32, 55], ra: 2.2, rb: 0.6}) +
        line(#{a: [-18, 22, 46], b: [-32, 36, 55], ra: 2.2, rb: 0.6}) +
        line(#{a: [16, 16, 47], b: [26, 26, 56], ra: 2.2, rb: 0.6})
    }).color("#3f9e6e");
// 南天: 正面右に赤い実の房と葉
let nanten = line(#{a: [14, 4, 44], b: [34, 15, 60], ra: 1.5, rb: 0.9}).color("#6b4a35") +
    sphere(3.2).move([36, 16, 63]).color("#d63a2f") +
    sphere(3.0).move([40.5, 13, 59.5]).color("#e04a3a") +
    sphere(3.0).move([32.5, 20.5, 59.5]).color("#c22e28") +
    sphere(2.8).move([37, 18.5, 56]).color("#d63a2f") +
    sphere(2.6).move([41.5, 18, 64]).color("#e04a3a") +
    sphere(6.5).scale([1, 0.45, 0.18]).rotateZ(0.6).move([25, 28, 55]).color("#4e9e5f");
// しめ縄の結び: 正面に金の結び目と白い輪
let bow = sphere(3.8).move([26.8, 26.8, 41.5]).color("#f2c14e") +
    sphere(6.4).scale([1, 0.35, 0.55]).rotateZ(0.9).move([32.5, 21, 42]).color("#ffffff") +
    sphere(6.4).scale([1, 0.35, 0.55]).rotateZ(-0.9).move([21, 32.5, 42]).color("#ffffff");
// 顔: 藁巻きの正面に閉じた目とほっぺ
let face = smoothness(1.2, || {
    line(#{a: [26.5, 16.5, 26.5], b: [30.5, 20.5, 24.5], ra: 2.1, rb: 2.1}) +
    line(#{a: [30.5, 20.5, 24.5], b: [33.5, 23.5, 26.5], ra: 2.1, rb: 2.1})
}).color("#3a3230") +
    smoothness(1.2, || {
        line(#{a: [16.5, 26.5, 26.5], b: [20.5, 30.5, 24.5], ra: 2.1, rb: 2.1}) +
        line(#{a: [20.5, 30.5, 24.5], b: [23.5, 33.5, 26.5], ra: 2.1, rb: 2.1})
    }).color("#3a3230") +
    sphere(3.4).scale([1, 1, 0.75]).move([26.8, 26.8, 19.5]).color("#e88ca0") +
    sphere(5.4).scale([1, 1, 0.7]).move([34.5, 13.5, 19.5]).color("#ffb3c2").opacity(0.8) +
    sphere(5.4).scale([1, 1, 0.7]).move([13.5, 34.5, 19.5]).color("#ffb3c2").opacity(0.8);
// きらきら: 半透明の金の小球
let sparkles = sphere(2.6).move([39, 8, 92]).color("#f2c14e").opacity(0.55) +
    sphere(2.0).move([8, 40, 80]).color("#f2c14e").opacity(0.5) +
    sphere(2.2).move([-39, -6, 100]).color("#f6a8c1").opacity(0.55) +
    sphere(1.8).move([40, -16, 76]).color("#f6a8c1").opacity(0.5);
base + bamboo_center + bamboo_right + bamboo_left + plum + pine + nanten + bow + face + sparkles
