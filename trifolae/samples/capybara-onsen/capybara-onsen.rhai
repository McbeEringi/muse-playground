// 温泉カピバラ (capybara-onsen) — 木桶の温泉でゆずを乗せてほっこり
// カメラは +X+Y 対角から見るので、正面はその方向
// 木桶: 円柱 + 縁の torus + 黒い箍2本
let tub = cylinder(37, 25, 2).moveZ(12.5).color("#b07a45") +
    torus(37).offset(3).moveZ(25).color("#c98d54") +
    torus(37.4).offset(1.3).moveZ(7).color("#4a3a2e") +
    torus(37.4).offset(1.3).moveZ(18).color("#4a3a2e") +
    // 桶の底の台
    cylinder(40, 4, 1.5).moveZ(2).color("#8a5a33");
// お湯: 半透明の水面 + 波紋の輪
let water = cylinder(34, 4, 1.5).moveZ(24).color("#7fd4e8").opacity(0.62) +
    torus(26).offset(0.9).moveZ(26.2).color("#e6fbff").opacity(0.75) +
    torus(17).offset(0.8).move([-4, -4, 26.2]).color("#e6fbff").opacity(0.65);
// 体: お湯に浸かった丸い体を smoothness で頭とつなぐ
let body = smoothness(5, || {
    sphere(24).scale([1, 1, 0.78]).move([-3, -3, 30]) +
    sphere(17).scale([1, 1, 0.95]).move([7, 7, 44])
}).color("#a9744f");
// 鼻先: つぶし球を正面へ。鼻の頭は少し濃い色
let snout = cube([20, 14, 14], 5).rotateZ(-PI() / 4)
        .move([16, 16, 39.5]).color("#bb8660") +
    cube([15, 6, 9], 3).rotateZ(-PI() / 4)
        .move([21, 21, 41]).color("#8a5a3c") +
    sphere(1.3).move([24.8, 20.4, 42.5]).color("#3a2a20") +
    sphere(1.3).move([20.4, 24.8, 42.5]).color("#3a2a20") +
    // 口元
    sphere(1).move([23.5, 23.5, 36.5]).color("#5a3d28");
// 耳: 丸い耳 + 内側のピンク
let ears = sphere(3.7).scale([1, 1, 0.9]).move([14.5, -2.5, 56.5]).color("#96633f") +
    sphere(3.7).scale([1, 1, 0.9]).move([-2.5, 14.5, 56.5]).color("#96633f") +
    sphere(2).move([16, -0.8, 57]).color("#e8a7a0") +
    sphere(2).move([-0.8, 16, 57]).color("#e8a7a0");
// 目: 閉じた目（短い line を少し弧に）+ ほっぺ
let face = smoothness(1.2, || {
    line(#{a: [24, 10, 49], b: [21.5, 12.5, 48.2], ra: 1.1, rb: 1.1}) +
    line(#{a: [21.5, 12.5, 48.2], b: [19.3, 14.7, 49], ra: 1.1, rb: 1.1})
}).color("#33241a") +
    smoothness(1.2, || {
        line(#{a: [10, 24, 49], b: [12.5, 21.5, 48.2], ra: 1.1, rb: 1.1}) +
        line(#{a: [12.5, 21.5, 48.2], b: [14.7, 19.3, 49], ra: 1.1, rb: 1.1})
    }).color("#33241a") +
    sphere(3).scale([1, 1, 0.7]).move([20.5, 7.5, 43]).color("#ff9fb6").opacity(0.8) +
    sphere(3).scale([1, 1, 0.7]).move([7.5, 20.5, 43]).color("#ff9fb6").opacity(0.8);
// 前足: 桶の縁にちょこんと置く
let paws = sphere(5.5).scale([1.15, 0.8, 0.65]).rotateZ(-PI() / 4)
        .move([25, 11, 27.5]).color("#bb8660") +
    sphere(5.5).scale([0.8, 1.15, 0.65]).rotateZ(-PI() / 4)
        .move([11, 25, 27.5]).color("#bb8660");
// 頭のゆず: つぶし球 + 葉っぱ
let yuzu = sphere(6.2).scale([1, 1, 0.85]).move([6.5, 6.5, 61.5]).color("#f5a623") +
    sphere(3.6).scale([1, 0.45, 0.2]).rotateZ(0.7).move([6.5, 6.5, 66.6]).color("#3f9e6e") +
    // お湯に浮かぶゆず2つ
    sphere(4.2).scale([1, 1, 0.85]).move([-24, 12, 26.5]).color("#f5a623") +
    sphere(2.4).scale([1, 0.45, 0.2]).rotateZ(-0.5).move([-24, 12, 30]).color("#3f9e6e") +
    sphere(3.6).scale([1, 1, 0.85]).move([13, -25, 26.5]).color("#f7b733");
// 桶の縁に掛けたタオル: 角丸直方体2枚重ね
let towel = cube([20, 7, 17], 2.5).rotateZ(-0.12).move([3, 34, 19]).color("#f6f1e7") +
    cube([20, 7.6, 4], 1.8).rotateZ(-0.12).move([3, 34, 13]).color("#7fb8c9");
// 湯気: 半透明のふわふわ球を立ちのぼらせる
let steam = sphere(3.6).move([-27, -10, 46]).color("#eaf6fb").opacity(0.5) +
    sphere(4.6).move([-31, -6, 59]).color("#eaf6fb").opacity(0.42) +
    sphere(3.4).move([-27, -13, 71]).color("#eaf6fb").opacity(0.34) +
    sphere(3.4).move([-10, -28, 50]).color("#eaf6fb").opacity(0.48) +
    sphere(4.4).move([-6, -32, 63]).color("#eaf6fb").opacity(0.38) +
    sphere(3).move([-12, -29, 74]).color("#eaf6fb").opacity(0.3);
tub + water + body + snout + ears + face + paws + yuzu + towel + steam
