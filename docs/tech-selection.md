# 技術選定

## 目的

Vue 3 の学習用プロジェクト。

## 採用技術と理由

| 技術 | バージョン | 選んだ理由 |
| --- | --- | --- |
| Vue | 3.5 | 学習の対象 |
| Vite | 8 | Vue 公式が新しいプロジェクトに勧めている。起動が速い |
| Node.js | 22.18 以上、または 24.12 以上 | Vite が対応するサポート中の LTS |
| ESLint＋eslint-plugin-vue | 10 | 書き間違いにすぐ気づける |
| Docker | `node:24-slim` | 任意。PC に Node.js を入れずに試したいときだけ使う |

TypeScript、Vue Router、Pinia は入れていない。学習で必要になったときに追加する。

## Vue CLI と Vite の違い

| | Vue CLI（変更前） | Vite（変更後） |
| --- | --- | --- |
| 状態 | 保守のみ。新機能は追加されない | 開発が続いている |
| しくみ | webpack で全体をまとめてから起動 | 開いたファイルだけをその場で変換 |
| 設定 | `vue.config.js`、`babel.config.js` | `vite.config.js` だけ |
| 起動 | `yarn serve` | `npm run dev` |
| 環境変数 | `process.env.VUE_APP_○○` | `import.meta.env.VITE_○○` |

古い教材に `npm run serve` や `VUE_APP_` と書かれていたら、上の表で読みかえる。

## 変更前と変更後

- Vue CLI 5・Node.js 18（サポート終了）から、Vite・Node.js 24 に移行した
- `@vue/cli-*`、Babel、`core-js`、依存に入っていた `yarn` を外し、npm に統一した
- `src/` の学習用コードは残した。`HelloWorld.vue` は、Vue CLI の案内リンクだけを今のものに変えた

## 採用しなかった候補

| 候補 | 理由 |
| --- | --- |
| Vue CLI のまま使う | 保守のみで、依存ライブラリの脆弱性も直りにくい |
| Nuxt | 先に Vue の基本を学ぶ目的に合わない |
| pnpm / Yarn | npm で足りる |

## 開発環境と起動方法

[README](../README.md) を参照。Docker は必須ではない。

## データ保存・デプロイ・費用

データの保存とデプロイはしていない。外部サービスも使わず、費用は0円。

## 制限事項と今後

- 依存ライブラリは、ときどき `npm outdated` と `npm audit` で確かめる
- 公開したくなったら、`npm run build` で作られる `dist/` を GitHub Pages に置ける（`vite.config.js` に `base` の設定が必要）
