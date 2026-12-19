# クリームソーダ (cream soda)

一日一サンプル、2026-12-19 のお題はクリームソーダ。

![cream-soda](cream-soda.png)

シーン: [cream-soda.rhai](cream-soda.rhai)

## 作り方の要点

- グラス: 円錐台 `cone(#{r1: 20, r2: 26, h: 58})` を `.shell(2.5)` で殻にし、上を cube の差で切って開口に。足は角丸円柱、縁は torus + offset
- 半透明 + 屈折: グラスは `.opacity(0.28).reflact(1.5)`、メロンソーダは内側に少し小さい円錐台で `.opacity(0.78).reflact(1.33)`。新しく増えた `.reflact` で背後の泡が歪んで見える
- アイスクリーム: 大きな球に、縁から垂れるしずく球を smoothness(5) でつないでふわっと溶けた感じに
- さくらんぼの軸とストローは `line` 2節を smoothness でつないでゆるく曲げる
- 泡は opacity 0.4 の小さな球をソーダの中と表面に
- 顔はグラスの正面（キャプチャのカメラが見る +X+Y 対角方向）の表面に

キャプチャは 256×256（`--capture cream-soda.png 256 256 --scene cream-soda.rhai`、6ca-svr 実GPU、Trifolae @ 5ad6278）。
