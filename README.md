# no-more-yarakashi-10k-au

[うっかりミスでアクティブユーザー1万人超えのサービスをサ終させた話](https://zenn.dev/mnonamer/articles/yarakashi-2025-eos-with-10k-au)を防ぐためのリポジトリです。

[`config.active_record.query_log_tags_enabled`](https://railsguides.jp/configuring.html#config-active-record-query-log-tags-enabled)のテストでもあります。

## 使い方

```bash
docker compose up -d
bundle
rails db:migrate
rails db:seed
```

その後、`docker compose logs -f postgres`でログを監視しながら、別のターミナルで以下のコマンドを実行します。

```bash
curl localhost:3000/list_data_bad
```

すると、PostgreSQLのログに以下のようなクエリログが出力されます。

```
postgres-1  | 2025-12-26 13:43:20.462 UTC [104] LOG:  duration: 3891.074 ms  statement: SELECT "mydata".* FROM "mydata" WHERE (text LIKE '%%') ORDER BY "mydata"."int1" ASC /*action='list_data_bad',application='NoMoreYarakashi10kAu',controller='application'*/
```

`action='list_data_bad'`の部分があることで、どのアクションで実行されたクエリなのかがわかります。
