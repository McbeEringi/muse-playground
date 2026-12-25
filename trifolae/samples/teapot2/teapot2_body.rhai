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
let body = smoothness(0.5, || {
    assembled - line(#{a: [8, 0, 32], b: [55, 0, 59], ra: 8.5, rb: 3.8})
});

// 底面を z=0 で平らに切る: 滑らかなブレンドで底が -1.79mm まで膨らみ、
// 平らな足ができていなかったため。プリント時の接地面を確保する
smoothness(0.5, || {
    body - cube(200).move([0, 0, -100])
})
