# ペンギン (penguin)

一日一サンプル、2026-12-21 のお題はペンギン。赤いマフラーを巻いて氷の上に立っています。

![penguin](penguin.png)

シーン: [penguin.rhai](penguin.rhai)

## 作り方の要点

- 体と頭: 縦に伸ばした球と球を smoothness(5) でふわっとつなぐ。白いお腹は正面（カメラが見る +X+Y 対角方向）に寄せた縦長の球
- 羽（フリッパー）: テーパー付き `line` を両脇に垂らす。足はつぶしたオレンジの球
- マフラー: 首の torus + 前に垂れる端（`line` + 球を smoothness(2) で）
- 顔: 目・ほっぺは小さな球、くちばしはテーパー付き `line` を正面へ
- 氷: 半透明の円柱に `.opacity(0.8).refract(1.31)`、氷の欠片は円錐を半透明 + 屈折で。雪だまりはつぶした白球

キャプチャは 256×256（`--capture penguin.png 256 256 --scene penguin.rhai`、6ca-svr 実GPU、Trifolae @ 69aeb21）。
