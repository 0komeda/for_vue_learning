# for_vue_learning

Vue 3 の学習用プロジェクト（Vite）。

## 起動

```bash
npm install
npm run dev       # http://localhost:8080
```

Docker の場合は `docker compose up --build`。

| コマンド | 内容 |
| --- | --- |
| `npm run build` | 公開用のファイルを `dist/` に作る |
| `npm run preview` | 作ったファイルを確認する |
| `npm run lint` | コードの問題を調べる |

技術選定の理由と変更の経緯は [docs/tech-selection.md](docs/tech-selection.md) を参照。
