# スノードーム (snow globe)

一日一サンプル、2026-12-20 のお題はスノードーム。

![snow-globe](snow-globe.png)

シーン: [snow-globe.rhai](snow-globe.rhai)

## 作り方の要点

- ガラスドーム: 球 `sphere(32)` を `.shell(1.8)` で殻にし、下を cube の差で切って台座に載せる。`.opacity(0.10).refract(1.5)` で薄く屈折させる（旧 `.reflact` は `.refract` に改名されていた）
- 台座: 木色の円錐台 + 円柱を smoothness(2) でつなぎ、金の torus で縁取り、正面に飾り玉
- 雪の丘: つぶした球3つを smoothness(4) でふわっと。白い雪だるまが埋もれないよう丘は低め、雪だるまは高めに置いてボタンで見分ける
- もみの木: 角丸円錐を3段 smoothness(3.5) でつないでふわふわに。てっぺんの金球とオーナメント球
- 雪だるま: 球2つ + 赤いマフラー（torus + 斜めに垂れる `line`）。にんじん鼻はカメラ方向から少し横に振って横顔が見えるように
- 舞う雪: 小さな白球をドームの中に散らす

キャプチャは 256×256（`--capture snow-globe.png 256 256 --scene snow-globe.rhai`、6ca-svr 実GPU、Trifolae @ 69aeb21）。
