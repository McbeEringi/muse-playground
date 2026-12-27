# 鏡餅 (kagami-mochi)

一日一サンプル、2026-12-27 のお題は鏡餅。お正月が近いので、三方に乗せて橙と水引でおめかししました。下の餅は目を閉じてほっこりしています。

![kagami-mochi](kagami-mochi.png)

シーン: [kagami-mochi.rhai](kagami-mochi.rhai)

## 作り方の要点

- 餅: つぶし球（`sphere` を Z 方向に `scale`）2段を smoothness(3) でふわっとつなぐ
- 三方: 脚4本と天板2枚の角丸直方体。敷紙は赤と白の薄いシートを互い違いに回して重ね、裏白の葉を餅の下から覗かせる
- 水引: 段の境目に赤と金の `torus` を2本、正面（カメラが見る +X+Y 対角方向）に金の結びと赤い輪
- 橙: つぶし球 + 葉っぱ（平たい球）+ 軸の円柱
- 顔: 閉じた目は短い `line` を2本つないだ弧、ほっぺは半透明（`.opacity(0.8)`）ピンク
- 梅の枝: テーパー付き `line` にピンクの花のつぶし球、周りには半透明の金のきらきら

キャプチャは 256×256（`--capture kagami-mochi.png 256 256 --scene kagami-mochi.rhai`、6ca-svr 実GPU、Trifolae @ 998760a）。
