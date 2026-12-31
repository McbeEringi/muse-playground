# 年越しそば (toshikoshi-soba)

一日一サンプル、2026-12-31 のお題は年越しそば。大晦日の一杯を、箸で麺を持ち上げたところで。海老天とかまぼこ、ねぎをのせて、湯気がふわり。

![toshikoshi-soba](toshikoshi-soba.png)

シーン: [toshikoshi-soba.rhai](toshikoshi-soba.rhai)

## 作り方の要点

- 器: 高台（円柱）+ 円錐台の丼 + 縁の `torus`、藍色に白い水玉。朱の縁の黒い丸盆にのせる
- 麺: つゆの円盤の上に平たい球の山、`torus` の輪を潰して重ねて麺のうねりに。箸先からは smoothness でつないだ細い `line` が垂れて山につながる
- 海老天: 太い `line` を曲げて衣の胴、しっぽは細くなる `line` を2本開いて扇に
- かまぼこ: 白い円柱スライスにピンクの `torus` の渦（なると風）、ねぎは小さい緑の輪
- 湯気: 半透明（`.opacity`）の白い球を薄く重ねる

キャプチャは 256×256（`--capture toshikoshi-soba.png 256 256 --scene toshikoshi-soba.rhai`、6ca-svr 実GPU、Trifolae @ 998760a）。
