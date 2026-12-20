// スノードーム (snow globe) — 屈折するガラス球の中に雪だるまともみの木
// 台座: 木の円錐台 + 金の縁取り
smoothness(2, || {
    cone(#{r1: 33, r2: 27, h: 16}).moveZ(8) +
    cylinder(29, 5, 2).moveZ(17)
}).color("#8a5a3b") +
torus(28.5).offset(1.8).moveZ(19.5).color("#d9a441") +
torus(32.2).offset(1.5).moveZ(2.5).color("#6e452a") +
// 台座正面の飾り玉
sphere(2.2).move([21.5, 21.5, 9]).color("#d94f5c") +
sphere(2.2).move([27.5, 12.5, 9]).color("#f2c14e") +
sphere(2.2).move([12.5, 27.5, 9]).color("#3f9e6e") +
// 雪の丘: つぶした球を smoothness でふわっと
smoothness(4, || {
    sphere(24.5).scale([1, 1, 0.28]).moveZ(19) +
    sphere(13).scale([1, 1, 0.35]).move([-11, 11, 21]) +
    sphere(11).scale([1, 1, 0.35]).move([12, -10, 21])
}).color("#f4f9ff") +
// もみの木: 円錐を3段、smoothness でつないでふわふわに
cylinder(2.6, 9, 1).move([-12, 10, 27]).color("#6e452a") +
smoothness(3.5, || {
    cone(#{r1: 12, r2: 3, h: 15, round: 2}).move([-12, 10, 38]) +
    cone(#{r1: 9.5, r2: 2.5, h: 13, round: 2}).move([-12, 10, 47]) +
    cone(#{r1: 7, r2: 1.5, h: 12, round: 2}).move([-12, 10, 56])
}).color("#2e7d5b") +
sphere(3).move([-12, 10, 64]).color("#f2c14e") +
sphere(2.2).move([-6.5, 15.5, 36]).color("#d94f5c") +
sphere(2.2).move([-16.5, 15.5, 42]).color("#f2c14e") +
sphere(2.2).move([-7.5, 14.5, 48]).color("#7ec8e3") +
sphere(2.2).move([-15.5, 13.5, 53]).color("#d94f5c") +
// 雪だるま: 球2つを smoothness で。雪の丘に埋もれないよう高めに
smoothness(3, || {
    sphere(10).scale([1, 1, 0.95]).move([12, -10, 32]) +
    sphere(7).move([12, -10, 45.5])
}).color("#ffffff") +
// マフラー: 首の torus + 斜めに垂れる端
torus(6.2).offset(2.3).move([12, -10, 40.5]).color("#d94f5c") +
line(#{a: [17.5, -5.5, 40], b: [23, -11, 32.5], ra: 2.2, rb: 2.0}).color("#d94f5c") +
// 顔 (カメラが見る +X+Y 対角方向へ): 目・にんじん鼻・ほっぺ
sphere(1.25).move([15.4, -4.2, 47.8]).color("#334") +
sphere(1.25).move([17.8, -6.6, 47.8]).color("#334") +
line(#{a: [16.6, -5.4, 45.5], b: [22.5, -2.0, 44.6], ra: 1.5, rb: 0.25}).color("#f08a2e") +
sphere(1.6).scale([1, 1, 0.7]).move([14.8, -2.8, 44]).color("#ffb3c2").opacity(0.9) +
sphere(1.6).scale([1, 1, 0.7]).move([19.2, -7.2, 44]).color("#ffb3c2").opacity(0.9) +
// 体のボタン (白い体と雪の丘を見分ける目印)
sphere(1.3).move([18.8, -3.2, 34]).color("#334") +
sphere(1.3).move([19.6, -2.4, 29.5]).color("#334") +
// 枝の腕
line(#{a: [19, -17, 36], b: [25, -22, 42], ra: 1.1, rb: 0.6}).color("#6e452a") +
line(#{a: [5, -3, 36], b: [-1, 2, 42], ra: 1.1, rb: 0.6}).color("#6e452a") +
// 舞う雪: 小さな白球をドームの中に散らす
sphere(1.6).move([0, 0, 66]).color("#ffffff").opacity(0.95) +
sphere(1.3).move([-20, -4, 52]).color("#ffffff").opacity(0.95) +
sphere(1.5).move([4, -20, 56]).color("#ffffff").opacity(0.95) +
sphere(1.2).move([20, 6, 62]).color("#ffffff").opacity(0.95) +
sphere(1.4).move([-4, 20, 58]).color("#ffffff").opacity(0.95) +
sphere(1.1).move([14, 14, 46]).color("#ffffff").opacity(0.95) +
sphere(1.3).move([-18, 16, 68]).color("#ffffff").opacity(0.95) +
sphere(1.1).move([22, -16, 48]).color("#ffffff").opacity(0.95) +
sphere(1.4).move([-8, -18, 64]).color("#ffffff").opacity(0.95) +
sphere(1.2).move([8, 4, 72]).color("#ffffff").opacity(0.95) +
// ガラスドーム: 球の殻を下で切って、半透明 + 屈折
smoothness(1.5, || {
    sphere(32).moveZ(50).shell(1.8) - cube([68, 68, 42]).moveZ(0)
}).color("#dff2f7").opacity(0.10).refract(1.5);
