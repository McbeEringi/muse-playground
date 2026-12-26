# 温泉カピバラ (capybara-onsen)

一日一サンプル、2026-12-26 のお題は温泉カピバラ。木桶の温泉に浸かって、頭にゆずを乗せて目を閉じてほっこりしています。お湯にもゆずが浮かんでいます。

![capybara-onsen](capybara-onsen.png)

シーン: [capybara-onsen.rhai](capybara-onsen.rhai)

## 作り方の要点

- 木桶: 円柱 + 縁の `torus` + 黒い箍（細い `torus`）2本、底に台の円盤
- お湯: 半透明（`.opacity(0.62)`）の水色の円盤 + 波紋の白い輪（`torus`、半透明）
- 体と頭: 球2つを smoothness(5) でふわっとつなぐ。鼻先はカピバラらしく角丸直方体（`cube`）で四角く blunt にし、鼻の頭は濃い色の小さい角丸直方体 + 鼻の穴
- 耳は小さい球 + 内側ピンク、閉じた目は短い `line` を2本つないだ弧、ほっぺは半透明ピンク
- 前足はつぶし球を桶の縁にちょこんと、タオルは角丸直方体2枚重ねを縁に掛ける
- ゆず: つぶし球 + 葉っぱ（平たい球）。頭の上とお湯に浮かぶ分
- 湯気は半透明（`.opacity(0.3〜0.5)`）の小球を後ろに立ちのぼらせる

キャプチャは 256×256（`--capture capybara-onsen.png 256 256 --scene capybara-onsen.rhai`、6ca-svr 実GPU、Trifolae @ 998760a）。
