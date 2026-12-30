// こたつみかん (kotatsu-mikan) — こたつ布団にみかんの山とお茶、すそからねこが顔を出す
// カメラは +X+Y 対角から見るので、正面はその方向。ねこは +X 面、しっぽは +Y 面から
// 敷物: 生成りのラグに緑の縁取り
let rug = cube([120, 120, 4], 2).moveZ(2).color("#e8dcc0") +
    cube([112, 4, 1.2], 0.6).move([0, 54, 4.4]).color("#7a9e7e") +
    cube([112, 4, 1.2], 0.6).move([0, -54, 4.4]).color("#7a9e7e") +
    cube([4, 112, 1.2], 0.6).move([54, 0, 4.4]).color("#7a9e7e") +
    cube([4, 112, 1.2], 0.6).move([-54, 0, 4.4]).color("#7a9e7e");
// こたつ布団: すそが広がる2段の角丸直方体を smoothness でつないでふんわり
let blanket = smoothness(6, || {
    cube([100, 100, 24], 10).moveZ(16) +
    cube([86, 86, 20], 9).moveZ(30)
}).color("#a83c30") +
    cube([100.5, 100.5, 6], 3).moveZ(9).color("#f3e3c2");
// 布団の水玉: 正面2面に生成りの丸を平たく貼る
let dots = sphere(3.2).scale([0.35, 1, 1]).move([49.6, -32, 22]).color("#f3e3c2") +
    sphere(3.2).scale([0.35, 1, 1]).move([49.6, -14, 17]).color("#f3e3c2") +
    sphere(3.2).scale([0.35, 1, 1]).move([49.6, -30, 13]).color("#f3e3c2") +
    sphere(3.2).scale([1, 0.35, 1]).move([-32, 49.6, 22]).color("#f3e3c2") +
    sphere(3.2).scale([1, 0.35, 1]).move([-14, 49.6, 17]).color("#f3e3c2") +
    sphere(3.2).scale([1, 0.35, 1]).move([2, 49.6, 22]).color("#f3e3c2") +
    sphere(3.2).scale([1, 0.35, 1]).move([-30, 49.6, 13]).color("#f3e3c2");
// 天板: 木の板 + 薄い天面
let table = cube([90, 90, 6], 3).moveZ(43).color("#9c6538") +
    cube([80, 80, 1.6], 0.8).moveZ(46.4).color("#ad7745");
// みかん: かごの上に4つ + てっぺんに1つ、葉っぱ付き
let basket = cylinder(25, 3.5, 1.5).move([-10, -10, 47.8]).color("#7a4e30") +
    torus(24.5).offset(2).move([-10, -10, 49.5]).color("#8f5c36") +
    cylinder(22, 2).move([-10, -10, 49]).color("#d9b380");
let mikan = smoothness(1.5, || {
    sphere(9.5).scale([1, 1, 0.82]).move([-19, -19, 57]) +
    sphere(9.5).scale([1, 1, 0.82]).move([-1, -19, 57]) +
    sphere(9.5).scale([1, 1, 0.82]).move([-19, -1, 57]) +
    sphere(9.5).scale([1, 1, 0.82]).move([-1, -1, 57])
}).color("#e86f0a") +
    sphere(9).scale([1, 1, 0.82]).move([-10, -10, 67.5]).color("#dd6508") +
    cylinder(1.3, 3.5).move([-10, -10, 75.5]).color("#5d7a3a") +
    sphere(6).scale([1, 0.45, 0.18]).rotateZ(0.7).move([-5, -13, 75]).color("#4e9e5f") +
    sphere(8).scale([1, 1, 0.82]).move([33, 31, 52.8]).color("#e86f0a") +
    cylinder(1.2, 3).move([33, 31, 59.8]).color("#5d7a3a");
// お茶: 湯呑みと半透明の湯気
let tea = cylinder(8.5, 10, 2).move([6, 31, 51]).color("#f3ead8") +
    torus(8.4).offset(1).move([6, 31, 54]).color("#4e8d8a") +
    cylinder(7.2, 1.2).move([6, 31, 55.8]).color("#7a9e4f") +
    sphere(3).scale([1, 1, 0.7]).move([6, 31, 61]).color("#ffffff").opacity(0.3) +
    sphere(3.8).scale([1, 1, 0.7]).move([9, 34, 67]).color("#ffffff").opacity(0.22) +
    sphere(4.6).scale([1, 1, 0.7]).move([5, 36, 73]).color("#ffffff").opacity(0.15);
// 読みかけの本
let book = cube([21, 15, 2.4], 0.8).rotateZ(0.4).move([20, -27, 47.6]).color("#f7f1e0") +
    cube([23, 17, 1.4], 0.7).rotateZ(0.4).move([20, -27, 49.2]).color("#4e8d8a");
// ねこ: +X 面のすそから顔と前足、閉じた目でぬくぬく
let cat = sphere(13).scale([1, 1, 0.9]).move([52, 18, 15]).color("#e6c9a0") +
    cone(#{r1: 6.5, r2: 0.8, h: 11}).scale([0.7, 1, 1]).rotateX(0.25).move([50, 9.5, 26.5]).color("#e6c9a0") +
    cone(#{r1: 6.5, r2: 0.8, h: 11}).scale([0.7, 1, 1]).rotateX(-0.25).move([50, 26.5, 26.5]).color("#e6c9a0") +
    cone(#{r1: 3.4, r2: 0.5, h: 6.5}).scale([0.5, 1, 1]).rotateX(0.25).move([53.5, 9.5, 26]).color("#ffb3c2") +
    cone(#{r1: 3.4, r2: 0.5, h: 6.5}).scale([0.5, 1, 1]).rotateX(-0.25).move([53.5, 26.5, 26]).color("#ffb3c2") +
    sphere(6).scale([1.2, 0.9, 0.55]).move([57, 6, 5.5]).color("#f7ead2") +
    sphere(6).scale([1.2, 0.9, 0.55]).move([57, 30, 5.5]).color("#f7ead2");
let cat_face = smoothness(1, || {
    line(#{a: [63, 9, 17.5], b: [64.5, 12, 16], ra: 1.7, rb: 1.7}) +
    line(#{a: [64.5, 12, 16], b: [63, 15, 17.5], ra: 1.7, rb: 1.7}) +
    line(#{a: [63, 21, 17.5], b: [64.5, 24, 16], ra: 1.7, rb: 1.7}) +
    line(#{a: [64.5, 24, 16], b: [63, 27, 17.5], ra: 1.7, rb: 1.7})
}).color("#3a3230") +
    sphere(2.1).scale([0.6, 1, 0.7]).move([64.8, 18, 14]).color("#e88ca0") +
    sphere(3.8).scale([0.35, 1, 0.8]).move([62, 7.5, 13]).color("#ffb3c2").opacity(0.8) +
    sphere(3.8).scale([0.35, 1, 0.8]).move([62, 28.5, 13]).color("#ffb3c2").opacity(0.8) +
    line(#{a: [46, 14, 25.5], b: [56, 14, 25], ra: 1.3, rb: 1.3}).color("#c9a06a") +
    line(#{a: [46, 18, 26], b: [56, 18, 25.5], ra: 1.3, rb: 1.3}).color("#c9a06a") +
    line(#{a: [46, 22, 25.5], b: [56, 22, 25], ra: 1.3, rb: 1.3}).color("#c9a06a");
// しっぽ: +Y 面からくるんと出て先だけ茶色
let tail = smoothness(2, || {
    line(#{a: [16, 48, 7], b: [32, 56, 7], ra: 4.5, rb: 4}) +
    line(#{a: [32, 56, 7], b: [45, 51, 10], ra: 4, rb: 3})
}).color("#f0dcc0") +
    sphere(3.4).move([46, 50.5, 10.5]).color("#c9a06a");
// きらきら: 半透明の金の小球
let sparkles = sphere(2.4).move([38, -6, 70]).color("#f2c14e").opacity(0.55) +
    sphere(1.9).move([-38, 14, 78]).color("#f2c14e").opacity(0.5) +
    sphere(2.1).move([6, 40, 66]).color("#f6a8c1").opacity(0.5);
rug + blanket + dots + table + basket + mikan + tea + book + cat + cat_face + tail + sparkles
