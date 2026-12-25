# Trifolae ティーポット

Trifolae のプリミティブ（sphere / cube / cylinder）と CSG（union / difference / intersection）と lineだけでモデリングしたティーポット。

- `teapot.rhai` — シーンファイル（単位 mm、+Z up、約110 × 75mm）

## 構成

- 胴体: 球2個の union（smoothness 付き） でふっくらした輪郭にし、底を cube の difference で平らにカット。台座は円柱
- 注ぎ口: line（両端半径 ra/rb）で先細りの管を作り、先端を回転させた cube の difference で斜めにカット
- 取っ手: 円柱2本の difference で中空リングを作り、cube の intersection で外側半分だけ残した
- 蓋: 潰した球 + 円柱スカート + つまみの球

## 表示・キャプチャ

Trifolae リポジトリのルートで:

```sh
SDF_SCENE=teapot.rhai cargo run --release -- --capture teapot.png 1280 720
```

（`teapot.rhai` を Trifolae リポジトリ側に置くか、パスで指定する）

## メモ

- **`cylinder` の引数は (高さ, 半径) の順**。半径・高さのつもりで書くと細い杭が生える。
- 作成・検証は 2026-12-06、Muse の VM 上でヘッドレスキャプチャ（Mesa Lavapipe）を使って確認した。
