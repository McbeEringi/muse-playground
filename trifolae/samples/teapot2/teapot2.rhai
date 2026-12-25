// 中空ティーポット本体 (3Dプリント用)
// 壁厚 2.4mm (shell)、口径 33mm、注ぎ口は中空で内部と貫通、取っ手付き

// 中心面形状: 球2個 + 足
let mid = smoothness(6.0, || {
    sphere(31).scale([1, 1, 0.85]).move([0, 0, 27])
    + sphere(26).scale([1, 1, 0.8]).move([0, 0, 42])
    + cylinder(20, 5).move([0, 0, 3.7])
});
let wall = mid.shell(2.4);

// 口の縁
let lip = torus(17).offset(2.4).move([0, 0, 58.5]);

// 注ぎ口 (先細り)
let spout = line(#{a: [26, 0, 36], b: [50, 0, 56], ra: 11.5, rb: 6.5});

// 取っ手: トーラスを内側で切り落とす
let handle = smoothness(0.5, || {
    torus(18).offset(3.6).rotate([PI() / 2, 0, 0]).move([-29, 0, 34])
    - cube(80).move([21, 0, 34])
});

// 口を開ける (縁を丸めるため k=4 のまま)
let assembled = smoothness(4.0, || {
    (wall + lip + spout + handle)
    - cylinder(16.5, 40).move([0, 0, 62])
});

// 注ぎ口の流路 (内部から貫通)
// 肩の壁に近い所を通るので、スムーズを小さくして壁への干渉を避ける
let body_shape = smoothness(0.5, || {
    assembled - line(#{a: [8, 0, 32], b: [55, 0, 59], ra: 8.5, rb: 3.8})
});

// 底面を z=0 で平らに切る (teapot2_body.rhai と同じ修正)
let body_flat = smoothness(0.5, || {
    body_shape - cube(200).move([0, 0, -100])
});

// ティーポットの蓋 (単体・プリント姿勢: 差し込み部の底面が z=0)
// 本体側の口は半径 16.5mm、差し込み部は半径 15.9mm (片側 0.6mm の隙間)

let lid_shape = smoothness(1.5, || {
    cylinder(15.9, 7).move([0, 0, 56.2])            // 差し込み部
    + cylinder(20.5, 3).move([0, 0, 61.3])          // フランジ
    + sphere(19).scale([1, 1, 0.38]).move([0, 0, 63]) // ドーム
    + cylinder(3, 4).move([0, 0, 69])               // つまみの軸
    + sphere(5.5).move([0, 0, 73])                  // つまみ
});

// 蓋をした状態の高さから、プリント姿勢 (底面 z=0) へ


(body_flat + lid_shape).color("#6ca")
