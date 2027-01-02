// ウーパールーパー (axolotl) — 水槽の中でふわり、半透明の尾びれと泡
// カメラは +X+Y 対角。頭は画面右 (-X+Y)、尾は画面左 (+X-Y) へ。
// 体軸方向へ楕円体を rotateZ(135°) で向けるのが基本形。

// 水槽: 砂底、水面の円盤と縁の輪（ガラスは半透明）
let tank = cylinder(50, 6, 2).moveZ(3).color("#e8d9b0") +
    cylinder(50, 2).moveZ(15).color("#8fd8ea").opacity(0.18).refract(1.33) +
    torus(50).offset(1.8).moveZ(15).color("#cfeef5").opacity(0.35) +
    torus(49).offset(1.8).moveZ(6).color("#cfeef5").opacity(0.3);

// 小石: 潰した球を砂の上に散らす
let pebbles = sphere(5).scale([1, 0.8, 0.45]).move([-34, 18, 7]).color("#b8c4c9") +
    sphere(4).scale([1, 0.8, 0.45]).move([16, 36, 7]).color("#d9a7b4") +
    sphere(4.5).scale([1, 0.8, 0.45]).move([38, 12, 7]).color("#9fc6bd") +
    sphere(3.5).scale([1, 0.8, 0.45]).move([-12, -40, 7]).color("#c9b8a3") +
    sphere(3).scale([1, 0.8, 0.45]).move([44, -22, 7]).color("#b8c4c9");

// 水草: 奥側 (-X-Y) に、うねる茎と細長い葉
let plants = smoothness(1.5, || {
    line(#{a: [-38, -10, 6], b: [-42, -14, 26], ra: 1.6, rb: 1.2}) +
    line(#{a: [-42, -14, 26], b: [-36, -20, 34], ra: 1.2, rb: 0.7}) +
    line(#{a: [-10, -40, 6], b: [-14, -44, 24], ra: 1.6, rb: 1.2}) +
    line(#{a: [-14, -44, 24], b: [-8, -48, 32], ra: 1.2, rb: 0.7})
}).color("#3f9e6e") +
    sphere(10).scale([0.4, 0.4, 1]).rotateX(0.35).move([-40, -16, 24]).color("#57b87e").opacity(0.9) +
    sphere(9).scale([0.4, 0.4, 1]).rotateY(-0.3).move([-12, -46, 22]).color("#4cab74").opacity(0.9) +
    sphere(7).scale([0.35, 0.35, 1]).rotateX(-0.3).move([-33, -24, 22]).color("#6cc48c").opacity(0.9);

// 体と頭: 楕円体2つを smoothness(6) でふわっとつなぐ。お腹は明るく
let body = smoothness(6, || {
    sphere(22).scale([1.5, 0.8, 0.7]).rotateZ(2.3562).moveZ(20) +
    sphere(19).scale([1.05, 1.0, 0.72]).rotateZ(2.3562).move([-21.2, 21.2, 23])
}).color("#ef93ab") +
    sphere(18).scale([1.35, 0.72, 0.6]).rotateZ(2.3562).move([4.2, 4.2, 14])
        .color("#ffc7d4");

// 尾: 芯のテーパー線に、半透明の尾びれと背びれ
let tail = line(#{a: [19.8, -19.8, 20], b: [41, -41, 23], ra: 9, rb: 3})
        .color("#ef93ab") +
    sphere(16).scale([1.7, 0.16, 0.62]).rotateZ(2.3562).move([33.9, -33.9, 24])
        .color("#ee7d97").opacity(0.55) +
    sphere(15).scale([1.6, 0.14, 0.4]).rotateZ(2.3562).move([5.7, -5.7, 35])
        .color("#f6a3b5").opacity(0.45);

// 外鰓: 頭の両脇に3本ずつ。カメラ向きだと潰れるので、後ろ (-u) と上下へ扇状に広げる
let gills = smoothness(2, || {
    line(#{a: [-5.7, 28.3, 26], b: [9.9, 24.1, 40], ra: 3.2, rb: 1.8}) +
    line(#{a: [-28.3, 5.7, 26], b: [-24.1, -9.9, 40], ra: 3.2, rb: 1.8})
}).color("#e14b68") +
    smoothness(2, || {
        line(#{a: [-5.7, 28.3, 26], b: [14.1, 22.7, 30], ra: 3.2, rb: 1.8}) +
        line(#{a: [-28.3, 5.7, 26], b: [-22.7, -14.1, 30], ra: 3.2, rb: 1.8})
    }).color("#ec647f") +
    smoothness(2, || {
        line(#{a: [-5.7, 28.3, 26], b: [12, 23.4, 19], ra: 3.2, rb: 1.8}) +
        line(#{a: [-28.3, 5.7, 26], b: [-23.4, -12, 19], ra: 3.2, rb: 1.8})
    }).color("#e14b68") +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([9.9, 24.1, 40])
        .color("#f0768a").opacity(0.9) +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([14.1, 22.7, 30])
        .color("#f28ba0").opacity(0.9) +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([12, 23.4, 19])
        .color("#f0768a").opacity(0.9) +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([-24.1, -9.9, 40])
        .color("#f0768a").opacity(0.9) +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([-22.7, -14.1, 30])
        .color("#f28ba0").opacity(0.9) +
    sphere(6).scale([1.3, 0.45, 0.7]).rotateZ(2.3562).move([-23.4, -12, 19])
        .color("#f0768a").opacity(0.9);

// 脚: 短い線4本、つま先は小球。奥側は少し濃く
let legs = smoothness(2, || {
    line(#{a: [-4.2, 21.2, 14], b: [-1, 25, 7], ra: 4.5, rb: 3.5}) +
    line(#{a: [21.2, -4.2, 14], b: [25, -1, 7], ra: 4.5, rb: 3.5})
}).color("#ef93ab") +
    smoothness(2, || {
        line(#{a: [-21.2, 4.2, 14], b: [-25, 1, 7], ra: 4.5, rb: 3.5}) +
        line(#{a: [4.2, -21.2, 14], b: [1, -25, 7], ra: 4.5, rb: 3.5})
    }).color("#ec97ac") +
    sphere(1.7).move([1.5, 27.5, 6]).color("#ef93ab") +
    sphere(1.7).move([-3.5, 27.5, 6]).color("#ef93ab") +
    sphere(1.7).move([27.5, 1.5, 6]).color("#ef93ab") +
    sphere(1.7).move([27.5, -3.5, 6]).color("#ef93ab");

// 顔: 目とハイライト、ほっぺ、にっこり口
let face = sphere(3.8).move([-19.8, 38.2, 29]).color("#33272b") +
    sphere(3.8).move([-38.2, 19.8, 29]).color("#33272b") +
    sphere(1.3).move([-18.4, 39.6, 30.6]).color("#ffffff") +
    sphere(1.3).move([-39.6, 21.2, 30.6]).color("#ffffff") +
    sphere(4.2).scale([1, 1, 0.6]).move([-13, 36, 21]).color("#ee7d97").opacity(0.85) +
    sphere(4.2).scale([1, 1, 0.6]).move([-36, 13, 21]).color("#ee7d97").opacity(0.85) +
    smoothness(1.2, || {
        line(#{a: [-25, 42, 21], b: [-31.5, 37.5, 18.5], ra: 1.1, rb: 1.1}) +
        line(#{a: [-31.5, 37.5, 18.5], b: [-37, 31, 21], ra: 1.1, rb: 1.1})
    }).color("#a34a5e");

// 泡: 半透明で屈折付きの小球を口元と尾の周りに
let bubbles = sphere(3).move([-40, 40, 32]).color("#dff6ff").opacity(0.4).refract(1.33) +
    sphere(2.2).move([-34, 46, 38]).color("#dff6ff").opacity(0.35).refract(1.33) +
    sphere(1.8).move([-44, 34, 39]).color("#dff6ff").opacity(0.35).refract(1.33) +
    sphere(2.6).move([30, -14, 36]).color("#dff6ff").opacity(0.35).refract(1.33) +
    sphere(1.9).move([14, -34, 34]).color("#dff6ff").opacity(0.3).refract(1.33);

tank + pebbles + plants + legs + tail + body + gills + face + bubbles
