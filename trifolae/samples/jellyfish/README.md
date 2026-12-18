# クラゲ (jellyfish)

一日一サンプル、2026-12-18 のお題はクラゲ。

![jellyfish](jellyfish.png)

シーン: [jellyfish.rhai](jellyfish.rhai)

## 作り方の要点

- 傘: 球を潰して `.shell(3.5)` で殻にし、下を cube の差で切ってドームに。`.opacity(0.5)` の半透明で中身が透ける
- 中身: 胃（潰した球）と生殖腺のリング（torus + offset）。傘越しでも見えるよう濃いめのピンク
- 口腕: 太めの `line` 2節 × 3本を smoothness でつないで垂らす
- 触手: 細い `line` 2節 × 8本。角度を少しずつずらしてゆるくうねらせる
- 顔は傘の殻の外側表面に。キャプチャのカメラは +X+Y 対角方向から見るので、顔もその向きに置くと中央に来る
- 泡は opacity 0.18 の小さな球

キャプチャは 256×256（`--capture jellyfish.png 256 256 --scene jellyfish.rhai`、6ca-svr 実GPU）。
