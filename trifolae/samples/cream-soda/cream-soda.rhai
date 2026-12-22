// クリームソーダ (cream soda) — 半透明のグラスとソーダ、.refract で屈折
// グラス: 円錐台の殻を上で切って開口に。底は円柱の足
smoothness(2, || {
    cone(#{r1: 20, r2: 26, h: 58}).moveZ(29).shell(2.5)
        - cube([90, 90, 24]).moveZ(66) +
    cylinder(21, 5, 2).moveZ(2.5)
}).color("#dff4f2").opacity(0.28).refract(1.5) +
// グラスの縁
torus(25.2).offset(1.9).moveZ(54).color("#eefaf8").opacity(0.45).refract(1.5) +
// メロンソーダ: グラスの内側に少し小さく。屈折で泡が歪んで見える
cone(#{r1: 17.2, r2: 22.6, h: 49}).moveZ(27.5)
    .color("#17a85c").opacity(0.78).refract(1.33) +
// 泡 (ソーダの中と表面)
sphere(3.2).move([8, 3, 18]).color("#eafff2").opacity(0.4) +
sphere(2.4).move([-6, 9, 30]).color("#eafff2").opacity(0.4) +
sphere(2.8).move([3, -11, 40]).color("#eafff2").opacity(0.4) +
sphere(2.0).move([-11, -4, 14]).color("#eafff2").opacity(0.4) +
sphere(3.6).scale([1, 1, 0.55]).move([10, 8, 52]).color("#eafff2").opacity(0.55) +
sphere(2.8).scale([1, 1, 0.55]).move([-12, 5, 52]).color("#eafff2").opacity(0.55) +
// アイスクリーム: 大きな球 + 縁から垂れるしずくを smoothness でつなぐ
smoothness(5, || {
    sphere(19).scale([1, 1, 0.85]).moveZ(63) +
    sphere(7).move([15, 6, 55]) +
    sphere(6).move([6, 15, 53]) +
    sphere(7.5).move([-8, 14, 56]) +
    sphere(6).move([-16, -3, 54]) +
    sphere(6.5).move([3, -16, 55]) +
    sphere(5.5).move([16, -7, 57])
}).color("#fff3dd") +
// さくらんぼと軸
sphere(6.5).move([7, 7, 79]).color("#e63950") +
smoothness(1.5, || {
    line(#{a: [7.0, 7.0, 84], b: [10.0, 10.0, 90], ra: 1.1, rb: 0.9}) +
    line(#{a: [10.0, 10.0, 90], b: [15.0, 13.0, 92], ra: 0.9, rb: 0.7})
}).color("#6b4a2f") +
// ストロー: 奥に傾けて立てる (2節でゆるく曲げる)
smoothness(2, || {
    line(#{a: [-4.0, 8.0, 36], b: [-13.0, 17.0, 66], ra: 3.2, rb: 3.2}) +
    line(#{a: [-13.0, 17.0, 66], b: [-19.0, 23.0, 88], ra: 3.2, rb: 3.2})
}).color("#ff7d9c") +
// 顔 (グラスの正面 = +X+Y 対角方向の表面に)
sphere(2.3).move([21.5, 11.7, 38]).color("#334") +
sphere(2.3).move([11.7, 21.5, 38]).color("#334") +
sphere(2.8).scale([1, 1, 0.7]).move([24.5, 6.5, 33]).color("#ffb3c2").opacity(0.85) +
sphere(2.8).scale([1, 1, 0.7]).move([6.5, 24.5, 33]).color("#ffb3c2").opacity(0.85);
