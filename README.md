# docker-php-server

Docker Composeを使用したmacOS向けのローカルPHP開発環境です。

- Apache
- PHP 8.3 / 8.5
- MariaDB
- phpMyAdmin

プロジェクトごとのDocker設定は不要で、`dev` コマンドから起動・切り替えできます。

## 動作環境

- macOS
- Docker Desktop
- 1Password CLI（`op`）
- Apache 2.4
- PHP 8.3 / 8.5
- MariaDB 11.8
- phpMyAdmin

## ディレクトリ構成

```text
/docker-php-server
├── /docker
│   ├── compose.yaml
│   ├── .env
│   ├── dev
│   └── php/
│       ├── Dockerfile
│       ├── entrypoint.sh
│       └── project.conf
└── /projects
    ├── /sample
    ├── /project-a
    └── /project-b
```

## 初期設定

### 1. 環境変数

`.env.example` をコピーして `.env` を作成し、1PasswordのSecret Referenceを設定します。

```dotenv
DB_ROOT_PASSWORD=op://Vault/Item/password
```

### 2. コマンドの登録

`dev` に実行権限を付与します。

```zsh
chmod +x dev
```

`~/.zshrc` に以下を追加します。パスは実際の配置先に合わせて変更してください。

```zsh
dev() {
  op run \
    --env-file="$HOME/docker-php-server/docker/.env" \
    -- "$HOME/docker-php-server/docker/dev" "$@"
}
```

設定を反映します。

```zsh
source ~/.zshrc
```

## コマンド

| コマンド | 内容 |
|---|---|
| `dev start project-a 8.5` | PHP 8.5で起動 |
| `dev start project-a 8.3` | PHP 8.3で起動 |
| `dev start project-b 8.5` | プロジェクト切替 |
| `dev stop` | 全コンテナ停止 |
| `dev status` | コンテナの状態確認 |
| `dev list` | プロジェクト一覧 |

同時に起動するPHPプロジェクトは1つのみです。切り替え時、MariaDBとphpMyAdminは再利用されます。

サンプル

```zsh
dev start sample 8.5
dev start sample 8.3
```

## アクセス先

| サービス | URL |
|---|---|
| PHP / Apache | http://localhost:8080/ |
| phpMyAdmin | http://localhost:8081/ |

MariaDBへの接続設定：

```text
Host: mariadb
Port: 3306
User: root
Password: 1Passwordで管理
```

プロジェクトごとに異なるデータベースを作成してください。

## プロジェクトの追加

`projects/` 内に新しいディレクトリを作成します。

```text
projects/
└── new-project/
    └── public/
        └── index.php
```

`public/` が存在する場合は自動的にDocumentRootとして使用され、存在しない場合はプロジェクト直下が公開されます。プロジェクト全体がコンテナにマウントされます。

```zsh
dev start new-project 8.5
```

## 留意事項

- Dockerイメージは再利用され、通常起動では毎回buildはしません
- Dockerfile変更時やPHP更新時は、別途イメージの再buildが必要です
- MariaDBのデータはDockerの名前付きボリュームに保存されます
  - `docker compose down -v` コマンドはDBデータが削除されるため、ご注意ください
- `/public` がないプロジェクトでは、機密ファイルの公開に注意してください

## ライセンス

MIT
