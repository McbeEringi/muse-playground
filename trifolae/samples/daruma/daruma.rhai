// だるま (daruma) — 座布団に座る赤いだるま。片目だけ入れて願掛け中
// カメラは +X+Y 対角から見るので、正面はその方向
// 後光: 半透明の金の輪を正面に向け、だるまを囲む
torus(36).offset(1.8).rotateX(PI() / 2).rotateZ(-PI() / 4).moveZ(50)
    .color("#f2c14e").opacity(0.35) +
// 座布団: 角が正面を向く角丸直方体 + 金の縁
cube([80, 80, 5], 2).moveZ(2.5).color("#d9a441") +
cube([76, 76, 9], 4).moveZ(7).color("#4a3f7a") +
// 体: 縦に少し伸ばした球を下で切って座らせる
smoothness(1.5, || {
    sphere(34).scale([1, 1, 1.05]).moveZ(42) - cube([90, 90, 22]).moveZ(0)
}).color("#d63a2f") +
// 髭: 黒いつぶし球を顔より少し下・奥に置き、縁だけ見せる
sphere(19).scale([1, 0.4, 1.05]).rotateZ(-PI() / 4).move([18.4, 18.4, 44.5]).color("#2b2b33") +
// 顔: クリーム色のつぶし球を正面に
sphere(19).scale([1, 0.4, 1.1]).rotateZ(-PI() / 4).move([19.4, 19.4, 51]).color("#f7e3c3") +
// 目: 白目2つ、瞳は片方だけ (願いが叶ったらもう片方を入れる)
sphere(5.5).scale([1, 0.45, 1]).rotateZ(-PI() / 4).move([16.3, 29.0, 55]).color("#ffffff") +
sphere(5.5).scale([1, 0.45, 1]).rotateZ(-PI() / 4).move([29.0, 16.3, 55]).color("#ffffff") +
sphere(2.6).move([18.4, 31.1, 55]).color("#1a1a22") +
// 眉: テーパー付き line を2本つないで弧に
smoothness(1.5, || {
    line(#{a: [13.1, 33.6, 63], b: [18.4, 30.4, 65], ra: 1.4, rb: 1.9}) +
    line(#{a: [18.4, 30.4, 65], b: [21.9, 25.5, 63.5], ra: 1.9, rb: 1.3})
}).color("#2b2b33") +
smoothness(1.5, || {
    line(#{a: [33.6, 13.1, 63], b: [30.4, 18.4, 65], ra: 1.4, rb: 1.9}) +
    line(#{a: [30.4, 18.4, 65], b: [25.5, 21.9, 63.5], ra: 1.9, rb: 1.3})
}).color("#2b2b33") +
// 鼻と口髭と口
sphere(2.4).scale([1, 1, 0.8]).move([25.1, 25.1, 50.5]).color("#e8b98a") +
smoothness(1.5, || {
    line(#{a: [23.3, 25.5, 47], b: [19.4, 30.1, 45.5], ra: 1.9, rb: 2.3}) +
    line(#{a: [19.4, 30.1, 45.5], b: [14.5, 32.9, 43.5], ra: 2.3, rb: 1.3})
}).color("#2b2b33") +
smoothness(1.5, || {
    line(#{a: [25.5, 23.3, 47], b: [30.1, 19.4, 45.5], ra: 1.9, rb: 2.3}) +
    line(#{a: [30.1, 19.4, 45.5], b: [32.9, 14.5, 43.5], ra: 2.3, rb: 1.3})
}).color("#2b2b33") +
sphere(2.8).scale([1, 1, 0.55]).move([24.4, 24.4, 44.5]).color("#c0392b") +
// ほっぺ: 半透明ピンク
sphere(3.4).scale([1, 1, 0.7]).move([13.8, 33.6, 47]).color("#ff8fab").opacity(0.85) +
sphere(3.4).scale([1, 1, 0.7]).move([33.6, 13.8, 47]).color("#ff8fab").opacity(0.85) +
// お腹の金模様: 金の円盤に赤い円盤を重ねて輪に
sphere(12.5).scale([1, 0.3, 1]).rotateZ(-PI() / 4).move([20.9, 20.9, 30]).color("#f2c14e") +
sphere(9).scale([1, 0.3, 1]).rotateZ(-PI() / 4).move([21.9, 21.9, 30]).color("#d63a2f") +
sphere(3.2).move([23.2, 23.2, 30]).color("#f2c14e") +
// 脇の金ドット
sphere(3).move([-23.3, 23.3, 30]).color("#f2c14e") +
sphere(3).move([23.3, -23.3, 30]).color("#f2c14e") +
sphere(2.4).move([-25.5, 16.3, 44]).color("#f2c14e") +
sphere(2.4).move([16.3, -25.5, 44]).color("#f2c14e") +
// 座布団の上のみかん: つぶし球 + 葉っぱ
sphere(7).scale([1, 1, 0.85]).move([29, 9, 16]).color("#e8720c") +
sphere(4).scale([1, 0.5, 0.22]).rotateZ(0.6).move([29, 9, 22.2]).color("#3f9e6e") +
sphere(7).scale([1, 1, 0.85]).move([9, 29, 16]).color("#e8720c") +
sphere(4).scale([1, 0.5, 0.22]).rotateZ(-0.6).move([9, 29, 22.2]).color("#3f9e6e");
