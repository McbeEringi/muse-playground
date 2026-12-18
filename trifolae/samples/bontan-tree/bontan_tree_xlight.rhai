// 若木にボンタン 5個 — パフォーマンステスト用シーン (最軽量版: 分岐深さ-2)
// 果実と葉は assets/bontan.rhai の作り方を流用、背景はボンタンアメ正面パッケージの濃紺

fn rnd(n) { let x = sin(n * 127.1 + 311.7) * 43758.5453; x - floor(x) }
fn rr(n, a, b) { a + (b - a) * rnd(n) }
fn norm(v) {
    let l = sqrt(v[0]*v[0] + v[1]*v[1] + v[2]*v[2]);
    [v[0]/l, v[1]/l, v[2]/l]
}
fn perturb(dir, seed, spread) {
    norm([
        dir[0] + rr(seed + 1.0, -spread, spread),
        dir[1] + rr(seed + 2.0, -spread, spread),
        dir[2] + rr(seed + 3.0, -spread * 0.45, spread * 0.75) + 0.10
    ])
}

// 葉: bontan.rhai のレンズ形 (2円の交わり) を押し出して曲げたもの
// 原点が葉柄側、-X 方向に伸びる
fn leaf(seed, s) {
    let g = if rnd(seed + 7.0) > 0.45 { "#1d7a3a" } else { "#2f9e4c" };
    (circle(8).move([0, -4]) * circle(8).move([0, 4]))
        .move([-7, 0]).linear_extrude(1)
        .bend([0.035, -0.05, 0])
        .scale(s)
        .color(g)
}
fn leaf_at(seed, pos) {
    leaf(seed, rr(seed + 5.0, 1.5, 2.3))
        .rotate([rr(seed + 11.0, -0.9, 0.9), rr(seed + 12.0, -0.7, 0.7), rr(seed + 13.0, 0.0, 6.283)])
        .move(pos)
}

// 果実: offset した円の rotate_extrude で極が少し凹んだ球 (bontan.rhai 方式)
fn fruit(seed, r) {
    let y = if rnd(seed + 3.0) > 0.5 { "#f6c93c" } else { "#eebd2e" };
    smoothness(2, || {
        circle(r * 0.8).move([r * 0.2, 0]).rotate_extrude().color(y)
        + line(#{a: [0, 0, r * 0.62], b: [r * 0.14, 0, r * 1.18], ra: r * 0.10, rb: r * 0.055}).color("#5a7a2e")
        + leaf(seed, r / 13.0)
            .rotate([0.3, -0.5, rr(seed + 9.0, 0.0, 6.283)])
            .move([r * 0.1, 0, r * 0.95])
    })
}

// 枝: 再帰的に分岐し、先端と節に葉を付ける
fn branch(seed, pos, dir, len, rad, depth) {
    let end = [pos[0] + dir[0] * len, pos[1] + dir[1] * len, pos[2] + dir[2] * len];
    let parts = [line(#{a: pos, b: end, ra: rad, rb: rad * 0.6}).color("#6e4b2e")];
    if depth <= 0 {
        for i in 0..3 {
            parts.push(leaf_at(seed + i * 13.7, end));
        }
    } else {
        let n = if rnd(seed) > 0.4 { 3 } else { 2 };
        for i in 0..n {
            let s2 = seed * 1.71 + i * 29.3 + 3.1;
            let nd = perturb(dir, s2, 0.55);
            parts.push(branch(s2, end, nd, len * rr(s2 + 4.0, 0.60, 0.76), rad * 0.6, depth - 1));
        }
        if depth <= 2 {
            parts.push(leaf_at(seed + 41.0, end));
            parts.push(leaf_at(seed + 53.0, end));
        }
    }
    union(2.5, parts)
}

let trunk_top = [6, 0, 118];
let tree = smoothness(3, || {
    // 幹: 少し傾いだ若木
    line(#{a: [0, 0, -4], b: [2, 0, 62], ra: 9, rb: 6.5}).color("#6e4b2e")
    + line(#{a: [2, 0, 62], b: trunk_top, ra: 6.5, rb: 4.2}).color("#6e4b2e")
    // 主枝 3本
    + branch(11.0, trunk_top, norm([0.15, 0.1, 1.0]), 52, 4.0, 2)
    + branch(23.0, [4, 0, 104], norm([-0.85, 0.25, 0.75]), 46, 3.4, 2)
    + branch(37.0, [5, 0, 110], norm([0.9, -0.2, 0.7]), 46, 3.4, 2)
    + branch(51.0, [3, 0, 92], norm([0.1, 0.95, 0.55]), 40, 3.0, 1)
});

// 果実 5個 (枝先から吊るす想定で手配置) + 落ちた実 1個
let fruits = smoothness(2, || {
    fruit(101.0, 27).move([-58, 34, 158])
    + fruit(202.0, 30).move([52, 42, 172])
    + fruit(303.0, 25).move([8, 58, 196])
    + fruit(404.0, 28).move([-30, -48, 186])
    + fruit(505.0, 24).move([66, -18, 138])
    + fruit(606.0, 26).rotate([0.4, 0.2, 1.2]).move([-72, 58, 20])
});

// 背景: パッケージの濃紺の壁 + 赤い帯を思わせる地面
let backdrop = cube([760, 40, 560], 18).move([0, -190, 210]).color("#1a2456");
let ground = cylinder(200, 10).move([0, 0, -5]).color("#7e1d24");

backdrop + ground + tree + fruits
