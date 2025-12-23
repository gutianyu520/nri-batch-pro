# GitHub アップロード手順

このプロジェクトを GitHub にアップロードする手順です。

## ステップ 1: Git ユーザー情報の設定

まず、Git のユーザー情報を設定してください：

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

または、このリポジトリのみに設定する場合：

```bash
cd nri-batch-pro
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

## ステップ 2: 初回コミット

ユーザー情報を設定後、初回コミットを実行：

```bash
cd nri-batch-pro
git add .
git commit -m "Initial commit: NRI Batch Project with dynamic packaging support"
```

## ステップ 3: GitHub でリポジトリを作成

1. GitHub にログイン: https://github.com
2. 右上の「+」ボタンをクリック → 「New repository」を選択
3. リポジトリ情報を入力：
   - **Repository name**: `nri-batch-pro`（または任意の名前）
   - **Description**: `Maven project with dynamic packaging support for multiple main classes`
   - **Visibility**: **Public**（公開）を選択
   - **Initialize this repository with**: チェックを外す（既にローカルで初期化済みのため）
4. 「Create repository」をクリック

## ステップ 4: リモートリポジトリを追加してプッシュ

GitHub でリポジトリを作成すると、以下のようなコマンドが表示されます。それに従って実行してください：

```bash
cd nri-batch-pro

# リモートリポジトリを追加（YOUR_USERNAME を実際の GitHub ユーザー名に置き換えてください）
git remote add origin https://github.com/YOUR_USERNAME/nri-batch-pro.git

# または SSH を使用する場合
# git remote add origin git@github.com:YOUR_USERNAME/nri-batch-pro.git

# メインブランチを main に設定（GitHub のデフォルト）
git branch -M main

# リモートリポジトリにプッシュ
git push -u origin main
```

## 認証について

GitHub へのプッシュには認証が必要です：

### Personal Access Token を使用する場合（推奨）

1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. 「Generate new token (classic)」をクリック
3. スコープで `repo` にチェック
4. トークンを生成し、コピー
5. プッシュ時にパスワードの代わりにトークンを入力

### SSH キーを使用する場合

1. SSH キーを生成（まだ持っていない場合）：
   ```bash
   ssh-keygen -t ed25519 -C "your.email@example.com"
   ```
2. 公開鍵を GitHub に追加：
   - GitHub → Settings → SSH and GPG keys → New SSH key
   - 生成された `~/.ssh/id_ed25519.pub` の内容をコピーして追加

## 完了後の確認

プッシュが成功すると、GitHub のリポジトリページでプロジェクトのファイルが表示されます。

## トラブルシューティング

### 認証エラーが発生する場合

- Personal Access Token を使用していることを確認
- HTTPS の場合は、Git Credential Manager を使用することを推奨

### プッシュが拒否される場合

- リモート URL が正しいか確認：`git remote -v`
- ブランチ名が `main` または `master` であることを確認

