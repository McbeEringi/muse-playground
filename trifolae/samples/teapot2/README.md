# Trifolae ティーポット2（中空・プリント用）

新しい SDF API（演算子 CSG、shell、テーパー付き line、torus）で作った、3D プリントして実際に使える仕様のティーポット。

- `teapot2_body.rhai` — 本体（中空、注ぎ口の流路が内部から貫通）
- `teapot2_lid.rhai` — 蓋（分離式、プリント姿勢で底面が z=0）
- `teapot2.rhai` — 蓋をした状態の合体シーン（キャプチャ用）

## 仕様

- 壁厚 2.4mm（中心面形状に `.shell(2.4)`）
- 口は ⌀33mm、縁に torus のリップ
- 注ぎ口は両端半径指定の `line` で先細りの管、細い `line` を引いて流路を抜いた
- 取っ手は `torus(...).offset(...)` を内側で切り落としたループ
- 蓋の差し込み部は ⌀31.8mm（口に対して片側 0.6mm の隙間）
- 容量は概算で 80〜100ml

## 表示・書き出し

Trifolae リポジトリのルートで:

```sh
SDF_SCENE=teapot2.rhai ./target/release/trifolae --capture teapot2.png 1280 720
SDF_SCENE=teapot2_body.rhai ./target/release/trifolae --export stl 0.5   # 本体
SDF_SCENE=teapot2_lid.rhai ./target/release/trifolae --export stl 0.4    # 蓋
```

（STL はバイナリのためこのリポジトリには入れていない。上記コマンドで再生成できる。本体は 0.5mm セルで約33.6万面、蓋は 0.4mm で約6.7万面）

## メモ

- 流路を k=4 の smooth difference で抜くと、肩の壁に近い所で外側にクレーター状の凹みが出た。スムーズの干渉範囲が壁厚 2.4mm に対して大きすぎるのが原因で、流路だけ k=0.5 の別ブロックで引いて解消した。薄壁と smooth CSG の組み合わせでは注意。
- 作成・検証は 2026-12-07、Muse の VM 上でヘッドレスキャプチャと断面シーン（前方半分をカット）で内部構造を確認した。対象コミット: McbeEringi/Trifolae @ c6b4e1a
