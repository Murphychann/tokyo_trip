# Tokyo Trip 2026
## ローカルで確認
`index.html` をブラウザで開くだけ(この端末にのみ保存)。
## 共有を有効にする
1. supabase.com でプロジェクトを作成
2. SQL Editor で `schema.sql` を実行
3. `index.html` の `SB_URL` と `SB_ANON` に Project URL と anon(publishable)キーを入力
   - 静的サイトなので環境変数は使いません。anonキーは公開前提で、RLSで保護します。service_roleキーは書かないでください。
## デプロイ(Vercel)
このフォルダをGitHubに置き、VercelでImport(Framework: Other、ビルドなし)。
## 共有するURL
デプロイ後のサイトを開き「招待URLをコピー」(末尾の `#t=...` が合言葉)。
URLを知る人は全員編集できるので、公開の場に貼らないでください。ローカルで入力した内容は共有版に引き継がれません。
