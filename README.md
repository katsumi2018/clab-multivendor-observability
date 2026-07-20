# clab-multivendor-observability

Arista cEOS、Juniper cJunosEvolved、SONiC VMを使用した、マルチベンダーネットワークのObservability検証環境です。

Containerlab上にネットワーク環境を構築し、gNMIストリーミングテレメトリとsyslogを収集します。収集したメトリクスとログをGrafanaで可視化し、Grafana MCP Serverを介してCodexから自然言語で調査できる構成としています。
<img width="1247" height="645" alt="image" src="https://github.com/user-attachments/assets/52800139-c470-4bc5-ad09-aae07f5245bd" />


## 構成

### ネットワーク機器

* Arista cEOS
* Juniper cJunosEvolved
* SONiC VM

各ネットワーク機器はeBGPで接続し、リンク障害時に別経路へ迂回できる構成です。

<img width="992" height="286" alt="image" src="https://github.com/user-attachments/assets/9117acf2-3189-48b7-9da0-a531fd4a95e5" />

### Observability

* gNMIc
* Prometheus
* Vector
* Loki
* Grafana
* Grafana MCP Server

## データ収集の流れ

### メトリクス

```text
ネットワーク機器
    ↓ gNMI Subscribe
gNMIc
    ↓
Prometheus
    ↓
Grafana
```

### ログ

```text
ネットワーク機器
    ↓ syslog
Vector
    ↓
Loki
    ↓
Grafana
```

### Codexからの調査

```text
利用者
    ↓ 自然言語
Codex
    ↓ MCP
Grafana MCP Server
    ↓
Grafana
    ├─ Prometheus
    └─ Loki
```

## この環境で試したこと

Grafana MCP Serverを利用し、Codexから自然言語で次の調査を行いました。

* インターフェースの入力・出力トラフィックを表示するGrafanaダッシュボードの作成
* 全ネットワーク機器のsyslogを横断したBGP状態変化の調査
* リンク障害の原因、BGPセッションへの影響、トラフィック迂回状況の調査

ログとメトリクスを組み合わせることで、インターフェースの停止、BGPセッションの切断、代替経路へのトラフィック切り替えを時系列で確認できます。

## 詳細

環境構成、ネットワークOSイメージの準備、セットアップ方法、Grafana MCP Serverの設定、Codexからの調査例については、次の記事を参照してください。

[Grafana MCP×Codexでマルチベンダーネットワークの障害を調査してみた](https://qiita.com/k-maki/items/4dd1c125dc5a81f7cfbc)

## 注意事項

本リポジトリはローカルの検証環境を目的としています。

ネットワークOSイメージの取得方法やライセンスについては、各ベンダーおよび各プロジェクトの利用条件に従ってください。

また、初期パスワードや認証なしのMCP接続を使用する場合は、外部からアクセスできない検証環境に限定してください。

[1]: https://qiita.com/k-maki/items/4dd1c125dc5a81f7cfbc "Grafana MCP×Codexでマルチベンダーネットワークの障害を調査してみた #Network - Qiita"
