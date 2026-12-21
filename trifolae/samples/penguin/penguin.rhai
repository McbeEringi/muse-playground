// ペンギン (penguin) — 赤いマフラーを巻いて氷の上に立つペンギン
// カメラは +X+Y 対角から見るので、正面はその方向
// 氷: 半透明の円柱 + 屈折する氷の欠片
cylinder(38, 9, 3).moveZ(4.5).color("#bfe6f2").opacity(0.8).refract(1.31) +
cone(#{r1: 7, r2: 0.5, h: 20, round: 1.5}).move([-27, 15, 18])
    .color("#cfeef8").opacity(0.65).refract(1.31) +
cone(#{r1: 5, r2: 0.5, h: 14, round: 1.2}).move([16, -29, 15])
    .color("#cfeef8").opacity(0.65).refract(1.31) +
// 氷の上の雪だまり
sphere(11).scale([1, 1, 0.28]).move([-24, -14, 9]).color("#f4f9ff") +
sphere(7).scale([1, 1, 0.3]).move([30, -6, 9]).color("#f4f9ff") +
sphere(6).scale([1, 1, 0.3]).move([-8, 30, 9]).color("#f4f9ff") +
// 体と頭: 球を smoothness でふわっとつなぐ
smoothness(5, || {
    sphere(26).scale([1, 1, 1.15]).moveZ(38) +
    sphere(18).moveZ(68)
}).color("#24344d") +
// 白いお腹: 正面 (+X+Y) に寄せた縦長の球
sphere(19).scale([1, 1, 1.2]).move([9, 9, 36]).color("#ffffff") +
// 羽 (フリッパー): テーパー付き line を両脇に垂らす
line(#{a: [-17, 14.1, 48], b: [-21.2, 25.5, 30], ra: 6.5, rb: 2.8}).color("#2b3a55") +
line(#{a: [14.1, -17, 48], b: [25.5, -21.2, 30], ra: 6.5, rb: 2.8}).color("#2b3a55") +
// 足: つぶした球を正面に
sphere(9).scale([1, 1, 0.35]).move([6.4, 21.9, 9.5]).color("#f08a2e") +
sphere(9).scale([1, 1, 0.35]).move([21.9, 6.4, 9.5]).color("#f08a2e") +
// マフラー: 首の torus + 前に垂れる端
torus(17).offset(4.5).moveZ(58).color("#d94f5c") +
smoothness(2, || {
    line(#{a: [8.5, 17, 56], b: [9.2, 21.9, 40], ra: 4, rb: 3.5}) +
    sphere(3.8).move([9.2, 21.9, 39])
}).color("#d94f5c") +
// 顔: 目・くちばし・ほっぺ (正面 = +X+Y 対角方向)
sphere(2.9).move([5.7, 15.6, 70]).color("#1a1a22") +
sphere(2.9).move([15.6, 5.7, 70]).color("#1a1a22") +
sphere(0.85).move([6.4, 16.3, 71]).color("#ffffff") +
sphere(0.85).move([16.3, 6.4, 71]).color("#ffffff") +
line(#{a: [11.3, 11.3, 63], b: [18.4, 18.4, 61], ra: 4.5, rb: 0.8}).color("#f08a2e") +
sphere(3).scale([1, 1, 0.7]).move([2.8, 18.4, 64]).color("#ff8fab").opacity(0.9) +
sphere(3).scale([1, 1, 0.7]).move([18.4, 2.8, 64]).color("#ff8fab").opacity(0.9);
