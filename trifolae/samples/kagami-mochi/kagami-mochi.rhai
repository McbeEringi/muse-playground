// 鏡餅 (kagami-mochi) — 三方に乗った鏡餅。橙と裏白、水引の結び付き
// カメラは +X+Y 対角から見るので、正面はその方向
// 梅の枝: 後ろ左に立てて、ピンクの花を咲かせる
smoothness(1.5, || {
    line(#{a: [-40, 14, 20], b: [-34, 22, 52], ra: 2.2, rb: 1.4}) +
    line(#{a: [-36, 19, 40], b: [-44, 28, 58], ra: 1.2, rb: 0.8})
}).color("#6b4a35") +
sphere(5).scale([1, 1, 0.75]).move([-34, 22, 56]).color("#f6a8c1") +
sphere(4).scale([1, 1, 0.75]).move([-44, 28, 62]).color("#f9c3d4") +
sphere(3.6).scale([1, 1, 0.75]).move([-29, 27, 48]).color("#f9c3d4") +
sphere(1.6).move([-31.5, 24.5, 58.5]).color("#fff3f6") +
sphere(1.3).move([-42, 30, 64]).color("#fff3f6") +
// 三方: 脚4本 + 天板2枚重ね
cube([10, 10, 14], 2).move([32, 32, 7]).color("#a97c50") +
cube([10, 10, 14], 2).move([32, -32, 7]).color("#a97c50") +
cube([10, 10, 14], 2).move([-32, 32, 7]).color("#a97c50") +
cube([10, 10, 14], 2).move([-32, -32, 7]).color("#a97c50") +
cube([92, 92, 6], 2).moveZ(17).color("#c49a68") +
cube([80, 80, 4], 2).moveZ(22).color("#d9b47f") +
// 敷紙: 赤と白の薄いシートを互い違いに回して重ねる
cube([74, 74, 1.6], 0.8).rotateZ(PI() / 4).moveZ(24.8).color("#d63a2f") +
cube([68, 68, 1.6], 0.8).moveZ(26.2).color("#ffffff") +
// 裏白: 緑の葉を餅の下から両脇へ覗かせる
sphere(16).scale([1, 0.45, 0.14]).rotateZ(0.5).move([30, 6, 27.5]).color("#4e9e5f") +
sphere(16).scale([1, 0.45, 0.14]).rotateZ(-0.5).move([6, 30, 27.5]).color("#57ab68") +
// 餅: つぶし球2段を smoothness(3) でふわっとつなぐ
smoothness(3, || {
    sphere(34).scale([1, 1, 0.62]).moveZ(44) +
    sphere(24).scale([1, 1, 0.65]).moveZ(74)
}).color("#fff7ea") +
// 水引: 段の境目に赤と金の輪、正面に結び
torus(26.5).offset(1.3).moveZ(64.5).color("#d63a2f") +
torus(26.5).offset(1.0).moveZ(67.2).color("#f2c14e") +
sphere(3.2).move([19.5, 19.5, 65.8]).color("#f2c14e") +
sphere(5).scale([1, 0.35, 0.55]).rotateZ(0.9).move([24.5, 15.5, 66.5]).color("#d63a2f") +
sphere(5).scale([1, 0.35, 0.55]).rotateZ(-0.9).move([15.5, 24.5, 66.5]).color("#d63a2f") +
// 顔: 下の餅の正面に、閉じた目とほっぺ
smoothness(1.2, || {
    line(#{a: [25.4, 12.6, 51.5], b: [29.2, 16.4, 49.8], ra: 1.5, rb: 1.5}) +
    line(#{a: [29.2, 16.4, 49.8], b: [32.2, 19.4, 51.5], ra: 1.5, rb: 1.5})
}).color("#3a3230") +
smoothness(1.2, || {
    line(#{a: [12.6, 25.4, 51.5], b: [16.4, 29.2, 49.8], ra: 1.5, rb: 1.5}) +
    line(#{a: [16.4, 29.2, 49.8], b: [19.4, 32.2, 51.5], ra: 1.5, rb: 1.5})
}).color("#3a3230") +
sphere(3.2).scale([1, 1, 0.7]).move([24.2, 24.2, 45.5]).color("#e88ca0") +
sphere(4.4).scale([1, 1, 0.7]).move([31.5, 10.5, 46]).color("#ffb3c2").opacity(0.8) +
sphere(4.4).scale([1, 1, 0.7]).move([10.5, 31.5, 46]).color("#ffb3c2").opacity(0.8) +
// 橙: つぶし球 + 葉っぱ + 軸
sphere(11).scale([1, 1, 0.88]).moveZ(95).color("#f07d12") +
sphere(6).scale([1, 0.45, 0.2]).rotateZ(0.6).move([4.5, 4.5, 104.5]).color("#3f9e6e") +
cylinder(1.2, 5).moveZ(105).color("#6b4a35") +
// きらきら: 半透明の金の小球を周りに浮かべる
sphere(2.6).move([42, 18, 88]).color("#f2c14e").opacity(0.55) +
sphere(2.0).move([18, 44, 76]).color("#f2c14e").opacity(0.5) +
sphere(2.2).move([-40, -6, 92]).color("#f6a8c1").opacity(0.55) +
sphere(1.8).move([46, -14, 64]).color("#f6a8c1").opacity(0.5);
