// ふくろう (fukurou) — 枝にとまるふくろうと、半透明のお月さま
// カメラは +X+Y 対角から見るので、正面はその方向、左右は (1,-1) 方向
// お月さま: 後ろ横に浮かぶ半透明のつぶし球 + きらきら星
let moon = sphere(14).scale([1, 1, 1]).move([2, -50, 92]).color("#ffe9a8").opacity(0.92) +
    sphere(2.4).move([-34, -20, 96]).color("#fff3c4").opacity(0.6) +
    sphere(1.9).move([-44, 6, 82]).color("#ffe9a8").opacity(0.55) +
    sphere(2.1).move([36, -34, 70]).color("#fff3c4").opacity(0.5) +
    sphere(1.6).move([-18, -42, 68]).color("#ffffff").opacity(0.5);
// 枝: 左右方向 (1,-1) に伸びるテーパー付き line + 小枝
let branch = smoothness(2, || {
    line(#{a: [44, -44, 14], b: [-44, 44, 22], ra: 4.5, rb: 3.2}) +
    line(#{a: [-26, 26, 20], b: [-40, 34, 36], ra: 2.2, rb: 1.0}) +
    line(#{a: [30, -30, 15.5], b: [42, -24, 28], ra: 2.0, rb: 0.9})
}).color("#6b4a35") +
    // 葉っぱ: 平たい球を小枝の先に
    sphere(7).scale([1, 0.45, 0.18]).rotateZ(0.7).move([-42, 36, 40]).color("#4e9e5f").opacity(0.9) +
    sphere(6).scale([1, 0.45, 0.18]).rotateZ(-0.4).move([-34, 42, 38]).color("#57ab68").opacity(0.9) +
    sphere(6.5).scale([1, 0.45, 0.18]).rotateZ(0.3).move([44, -22, 32]).color("#4e9e5f").opacity(0.9) +
    sphere(5.5).scale([1, 0.45, 0.18]).rotateZ(1.1).move([38, -30, 34]).color("#6fbf7d").opacity(0.9);
// 体: 丸い体と頭を smoothness でふわっとつなぐ
let body = smoothness(4, || {
    sphere(27).scale([1, 1, 1.12]).moveZ(46) +
    sphere(22).scale([1, 1, 0.95]).moveZ(68)
}).color("#9a6b4a");
// おなか: 正面にクリーム色の平たい球 + 斑点
let belly = sphere(15).scale([0.55, 1.0, 1.15]).rotateZ(PI() / 4).move([14.5, 14.5, 40]).color("#f3e3c8") +
    sphere(2.2).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([22, 16, 47]).color("#c49a68") +
    sphere(2.2).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([16, 22, 47]).color("#c49a68") +
    sphere(2.2).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([20.5, 20.5, 40]).color("#c49a68") +
    sphere(2.0).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([22.5, 14, 33]).color("#c49a68") +
    sphere(2.0).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([14, 22.5, 33]).color("#c49a68");
// 羽: 両脇の平たい球
let wings = sphere(17).scale([1.05, 0.38, 1.35]).rotateZ(-PI() / 4).move([20, -20, 44]).color("#7d5438") +
    sphere(17).scale([0.38, 1.05, 1.35]).rotateZ(-PI() / 4).move([-20, 20, 44]).color("#7d5438");
// 耳羽: テーパー付き line を頭の両脇から立てる
let ears = smoothness(2.5, || {
    line(#{a: [13, -13, 82], b: [20, -20, 98], ra: 5.5, rb: 1.2}) +
    line(#{a: [-13, 13, 82], b: [-20, 20, 98], ra: 5.5, rb: 1.2})
}).color("#7d5438");
// 顔: 大きな白目 + 黒目 + ハイライト、くちばし、ほっぺ
let face = sphere(8.5).scale([0.5, 1, 1.1]).rotateZ(PI() / 4).move([20, 6, 70]).color("#fff8ec") +
    sphere(8.5).scale([0.5, 1, 1.1]).rotateZ(PI() / 4).move([6, 20, 70]).color("#fff8ec") +
    sphere(3.8).move([23.5, 9.5, 70]).color("#33241a") +
    sphere(3.8).move([9.5, 23.5, 70]).color("#33241a") +
    sphere(1.3).move([25, 11, 72.5]).color("#ffffff") +
    sphere(1.3).move([11, 25, 72.5]).color("#ffffff") +
    sphere(4.2).scale([0.7, 1, 0.75]).rotateZ(PI() / 4).move([17.5, 17.5, 61]).color("#f29b2e") +
    sphere(3.6).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([22, 2, 62]).color("#ffb3c2").opacity(0.75) +
    sphere(3.6).scale([0.5, 1, 0.7]).rotateZ(PI() / 4).move([2, 22, 62]).color("#ffb3c2").opacity(0.75);
// 足: 枝をつかむオレンジの指
let feet = smoothness(1.5, || {
    line(#{a: [13, -5, 22], b: [17, -1, 17], ra: 2.0, rb: 1.4}) +
    line(#{a: [10, -8, 22], b: [13, -3, 16.5], ra: 2.0, rb: 1.4}) +
    line(#{a: [-5, 13, 24], b: [-1, 17, 19], ra: 2.0, rb: 1.4}) +
    line(#{a: [-8, 10, 24], b: [-3, 13, 18.5], ra: 2.0, rb: 1.4})
}).color("#f29b2e");
moon + branch + body + belly + wings + ears + face + feet
