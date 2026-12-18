// 香箱座りのねこ (cat loaf) — smoothness で全部つなぐ
smoothness(6, || {
    // 体: 角丸の塊
    cube([64, 78, 34], 16).moveZ(17).color("#f0dfc2") +
    // 頭
    sphere(21).move([0, 34, 34]).color("#f0dfc2") +
    // ほっぺ
    sphere(11).move([-13, 44, 27]).color("#f0dfc2") +
    sphere(11).move([ 13, 44, 27]).color("#f0dfc2")
}) +
smoothness(2, || {
    // 耳 (平たく潰した円錐)
    cone(#{r1: 10, r2: 1, h: 17}).scale([1, 0.7, 1]).rotateZ( 0.3).move([-14, 29, 51]).color("#e8cfa8") +
    cone(#{r1: 10, r2: 1, h: 17}).scale([1, 0.7, 1]).rotateZ(-0.3).move([ 14, 29, 51]).color("#e8cfa8") +
    // しっぽ: 体の横に沿わせて巻く
    line(#{a: [26, -32, 8], b: [37, 2, 7], ra: 6, rb: 5}).color("#e8cfa8") +
    line(#{a: [37, 2, 7], b: [25, 34, 7], ra: 5, rb: 3.5}).color("#e8cfa8")
}) +
// 首輪の鈴 (#6ca)
sphere(4).move([0, 47, 19]).color("#66ccaa") +
// 目・鼻
sphere(2.4).move([-8, 52, 38]).color("#333") +
sphere(2.4).move([ 8, 52, 38]).color("#333") +
sphere(2.0).move([0, 54, 32]).color("#e88");
