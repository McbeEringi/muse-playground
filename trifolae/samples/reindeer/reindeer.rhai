// トナカイ (reindeer) — 赤い鼻とマフラーでクリスマスイブを待つトナカイ
// カメラは +X+Y 対角から見るので、正面はその方向
// 雪原: 白い円柱 + 雪だまり
cylinder(40, 8, 3).moveZ(4).color("#eef6ff") +
sphere(10).scale([1, 1, 0.3]).move([-26, -12, 8]).color("#ffffff") +
sphere(7).scale([1, 1, 0.3]).move([28, -14, 8]).color("#ffffff") +
sphere(6).scale([1, 1, 0.3]).move([-6, 32, 8]).color("#ffffff") +
// 体と頭: 球を smoothness でふわっとつなぐ
smoothness(5, || {
    sphere(25).scale([1, 0.92, 0.95]).rotateZ(-PI() / 4).moveZ(30) +
    sphere(19.5).scale([1, 0.95, 0.95]).rotateZ(-PI() / 4).move([1.4, 1.4, 64])
}).color("#a9744f") +
// クリーム色のお腹と口元: 正面 (+X+Y) に寄せたつぶし球
sphere(18).scale([0.85, 0.62, 1.1]).rotateZ(-PI() / 4).move([10.6, 10.6, 30]).color("#f3e2c7") +
sphere(11).scale([1.05, 0.65, 0.75]).rotateZ(-PI() / 4).move([9.9, 9.9, 58.5]).color("#f3e2c7") +
// 前脚と蹄: テーパー付き line を前に伸ばして座る
line(#{a: [16.3, -4.9, 22], b: [25.5, 1.4, 11], ra: 7, rb: 6}).color("#9c6a45") +
line(#{a: [-4.9, 16.3, 22], b: [1.4, 25.5, 11], ra: 7, rb: 6}).color("#9c6a45") +
sphere(6.5).scale([0.9, 1.1, 0.55]).rotateZ(-PI() / 4).move([29, 5, 9]).color("#5b4232") +
sphere(6.5).scale([0.9, 1.1, 0.55]).rotateZ(-PI() / 4).move([5, 29, 9]).color("#5b4232") +
// 腕: 両脇に垂らす line
line(#{a: [17, -11.3, 40], b: [25.5, -8.5, 27], ra: 5.5, rb: 4}).color("#9c6a45") +
line(#{a: [-11.3, 17, 40], b: [-8.5, 25.5, 27], ra: 5.5, rb: 4}).color("#9c6a45") +
// 耳: 横長のつぶし球 + ピンクの内耳
sphere(8).scale([1.15, 0.42, 0.6]).rotateZ(-PI() / 4).move([12.7, -14.1, 71]).color("#a9744f") +
sphere(8).scale([1.15, 0.42, 0.6]).rotateZ(-PI() / 4).move([-14.1, 12.7, 71]).color("#a9744f") +
sphere(5).scale([1.1, 0.35, 0.5]).rotateZ(-PI() / 4).move([15.2, -11.7, 71]).color("#e8a7a0") +
sphere(5).scale([1.1, 0.35, 0.5]).rotateZ(-PI() / 4).move([-11.7, 15.2, 71]).color("#e8a7a0") +
// 角: テーパー付き line の枝分かれを smoothness でつなぐ (左右対称)
smoothness(2, || {
    line(#{a: [4.9, -7.8, 76], b: [8.5, -12.7, 90], ra: 3.2, rb: 2.4}) +
    line(#{a: [8.5, -12.7, 90], b: [10.6, -16.3, 103], ra: 2.4, rb: 1.1}) +
    line(#{a: [6.4, -7.8, 82], b: [12, -4.9, 91], ra: 2, rb: 0.9}) +
    line(#{a: [9.2, -13.4, 94], b: [12.7, -8.5, 102], ra: 1.8, rb: 0.8}) +
    line(#{a: [8.5, -12.7, 90], b: [14.8, -14.8, 97], ra: 1.8, rb: 0.8})
}).color("#e6cfa3") +
smoothness(2, || {
    line(#{a: [-7.8, 4.9, 76], b: [-12.7, 8.5, 90], ra: 3.2, rb: 2.4}) +
    line(#{a: [-12.7, 8.5, 90], b: [-16.3, 10.6, 103], ra: 2.4, rb: 1.1}) +
    line(#{a: [-7.8, 6.4, 82], b: [-4.9, 12, 91], ra: 2, rb: 0.9}) +
    line(#{a: [-13.4, 9.2, 94], b: [-8.5, 12.7, 102], ra: 1.8, rb: 0.8}) +
    line(#{a: [-12.7, 8.5, 90], b: [-14.8, 14.8, 97], ra: 1.8, rb: 0.8})
}).color("#e6cfa3") +
// マフラー: 首の torus + 前に垂れる端 + 金の鈴
torus(16).offset(4.8).moveZ(49).color("#c93b4a") +
sphere(7).scale([0.85, 0.42, 1.65]).rotateZ(-PI() / 4).move([21.6, 6, 35]).color("#c93b4a") +
sphere(4.2).move([14.5, 14.5, 46.5]).color("#f2c14e") +
// 顔: 赤い鼻 (少し半透明)・目・ほっぺ
sphere(5).move([15.2, 15.2, 61]).color("#e23b3b").opacity(0.92) +
sphere(1.4).move([16.6, 18.4, 63.2]).color("#ffffff") +
sphere(2.8).move([17.7, 5, 68.5]).color("#1a1a22") +
sphere(2.8).move([5, 17.7, 68.5]).color("#1a1a22") +
sphere(0.85).move([18.4, 6.4, 69.7]).color("#ffffff") +
sphere(0.85).move([6.4, 18.4, 69.7]).color("#ffffff") +
sphere(3.2).scale([1, 1, 0.7]).move([17, 1.4, 61.5]).color("#ff8fab").opacity(0.85) +
sphere(3.2).scale([1, 1, 0.7]).move([1.4, 17, 61.5]).color("#ff8fab").opacity(0.85) +
// プレゼント箱: 緑の箱に金のリボンを十字に
cube([16, 16, 13], 1.5).rotateZ(-PI() / 4).move([-12, 30.4, 14.5]).color("#2e7d5b") +
cube([16.6, 4, 13.6], 1).rotateZ(-PI() / 4).move([-12, 30.4, 14.5]).color("#f2c14e") +
cube([4, 16.6, 13.6], 1).rotateZ(-PI() / 4).move([-12, 30.4, 14.5]).color("#f2c14e") +
// 舞う雪: 半透明の小さな球
sphere(1.8).move([-30, 6, 78]).color("#ffffff").opacity(0.85) +
sphere(1.4).move([8, -32, 88]).color("#ffffff").opacity(0.85) +
sphere(1.6).move([30, 18, 66]).color("#ffffff").opacity(0.85) +
sphere(1.3).move([-18, 30, 92]).color("#ffffff").opacity(0.85) +
sphere(1.5).move([24, -26, 52]).color("#ffffff").opacity(0.85);
