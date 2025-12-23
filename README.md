# NRI Batch Project（動的パッケージング）

異なる main クラスのプレフィックスに基づいて**動的パッケージング**をサポートする Maven プロジェクトで、Log4j2 を使用してログを出力します。

## プロジェクト構造

```
nri-batch-pro/
├── pom.xml
├── src/
│   └── main/
│       ├── java/com/example/
│       │   ├── TGPB00100Main.java
│       │   ├── TGPB00200Main.java
│       │   └── TGPB00300Main.java
│       └── resources/
│           └── log4j2.xml
├── script/
│   ├── run-jar.sh
│   ├── log/
│   │   └── application-YYYY-MM-DD.log
│   └── README.md
└── README.md
```

## 機能特性

- ✅ 単一の Maven プロジェクトで、複数の Main クラスを含む
- ✅ 各 Main クラスは異なるプレフィックスを使用（例：TGPB00100）
- ✅ **動的パッケージング**：パラメータでプレフィックスを渡し、対応する Main クラスを自動的に検索してパッケージング
- ✅ 新しい Main クラスごとに profile 設定を追加する必要がない
- ✅ Log4j2 を使用してログを出力

## ビルドとパッケージング

### プロジェクトのコンパイル
```bash
cd nri-batch-pro
mvn clean compile
```

### 指定された Main クラスの動的パッケージング

異なる main クラスのプレフィックスに基づいてパッケージングし、`-Dmain.prefix` パラメータでプレフィックスを指定します：

**Windows PowerShell の場合：**
```powershell
# TGPB00100Main をパッケージングし、TGPB00100.jar を生成
mvn clean package "-Dmain.prefix=TGPB00100"

# TGPB00200Main をパッケージングし、TGPB00200.jar を生成
mvn clean package "-Dmain.prefix=TGPB00200"

# TGPB00300Main をパッケージングし、TGPB00300.jar を生成
mvn clean package "-Dmain.prefix=TGPB00300"
```

**Linux/Mac または Git Bash の場合：**
```bash
# TGPB00100Main をパッケージングし、TGPB00100.jar を生成
mvn clean package -Dmain.prefix=TGPB00100

# TGPB00200Main をパッケージングし、TGPB00200.jar を生成
mvn clean package -Dmain.prefix=TGPB00200

# TGPB00300Main をパッケージングし、TGPB00300.jar を生成
mvn clean package -Dmain.prefix=TGPB00300
```

**注意：** PowerShell では `-D` パラメータを引用符で囲む必要があります。

パッケージング後の jar ファイルは `target` ディレクトリに配置され、ファイル名は渡されたプレフィックスになります：
- `target/TGPB00100.jar`
- `target/TGPB00200.jar`
- `target/TGPB00300.jar`

### jar ファイルの実行

**Windows PowerShell の場合：**
```powershell
# PowerShell の出力エンコーディングを UTF-8 に設定
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

# TGPB00100 を実行（UTF-8 エンコーディングを指定）
java -Dfile.encoding=UTF-8 -jar target\TGPB00100.jar

# TGPB00200 を実行
java -Dfile.encoding=UTF-8 -jar target\TGPB00200.jar

# TGPB00300 を実行
java -Dfile.encoding=UTF-8 -jar target\TGPB00300.jar
```

**注意：** PowerShell で日本語を正しく表示するには、上記のエンコーディング設定が必要です。または、PowerShell のコードページを UTF-8 に設定することもできます：
```powershell
chcp 65001
java -Dfile.encoding=UTF-8 -jar target\TGPB00100.jar
```

**Linux/Mac または Git Bash の場合：**
```bash
# TGPB00100 を実行（UTF-8 エンコーディングを指定）
java -Dfile.encoding=UTF-8 -jar target/TGPB00100.jar

# TGPB00200 を実行
java -Dfile.encoding=UTF-8 -jar target/TGPB00200.jar

# TGPB00300 を実行
java -Dfile.encoding=UTF-8 -jar target/TGPB00300.jar
```

**注意：** `-Dfile.encoding=UTF-8` パラメータを追加することで、ログファイル内の日本語文字が正しく表示されます。

## スクリプトを使用した実行

`script/run-jar.sh` スクリプトを使用すると、jar ファイルを簡単に実行し、ログを日単位で管理できます。

### スクリプトの使用方法

1. **jar ファイルを script ディレクトリにコピー：**
```bash
# 例：TGPB00100.jar を script ディレクトリにコピー
cp target/TGPB00100.jar script/
```

2. **スクリプトに実行権限を付与（初回のみ）：**
```bash
chmod +x script/run-jar.sh
```

3. **スクリプトを実行：**
```bash
# 方法 1: jar ファイル名を指定
cd script
./run-jar.sh TGPB00100.jar

# 方法 2: 自動検出（script ディレクトリ内の最初の jar ファイルを使用）
./run-jar.sh
```

### スクリプトの機能

- ✅ スクリプトと同じディレクトリ内の jar ファイルを実行
- ✅ ログを `script/log/` ディレクトリに日単位で出力
- ✅ ログファイル名：`application-YYYY-MM-DD.log`
- ✅ UTF-8 エンコーディングで実行
- ✅ 標準出力とエラー出力の両方をログファイルに記録

詳細は `script/README.md` を参照してください。

## 新しい Main クラスの追加

**非常に簡単です！** 以下の手順のみ：

1. 新しい Main クラスファイルを作成し、命名規則：`{プレフィックス}Main.java`
   - 例：`src/main/java/com/example/TGPB00400Main.java`
   - クラス名は `{プレフィックス}Main` である必要があります（例：`TGPB00400Main`）
   - パッケージ名は `com.example` である必要があります

2. 以下のコマンドで直接パッケージング：

**Windows PowerShell の場合：**
```powershell
mvn clean package "-Dmain.prefix=TGPB00400"
```

**Linux/Mac または Git Bash の場合：**
```bash
mvn clean package -Dmain.prefix=TGPB00400
```

**pom.xml を変更する必要はありません！** システムは自動的にプレフィックスに基づいて対応する Main クラスを検索します。

### Main クラスの命名規則

- クラス名形式：`{プレフィックス}Main.java`
- パッケージ名：`com.example`
- 完全クラス名：`com.example.{プレフィックス}Main`

例：
- プレフィックス `TGPB00100` → クラス名 `TGPB00100Main` → 完全クラス名 `com.example.TGPB00100Main`
- プレフィックス `TGPB00200` → クラス名 `TGPB00200Main` → 完全クラス名 `com.example.TGPB00200Main`

## ログ設定

プロジェクトは Log4j2 を使用してログを出力し、設定ファイルは `src/main/resources/log4j2.xml` にあります。

**注意：** Java プログラム自体はログファイルを生成しません。ログはコンソールにのみ出力され、`script/run-jar.sh` スクリプトを使用して実行する場合、スクリプトがコンソール出力を日単位のログファイルにリダイレクトします。

- コンソール出力：Log4j2 で設定
- ファイル出力：`script/run-jar.sh` スクリプトが処理（`script/log/application-YYYY-MM-DD.log`）

## 依存関係

- Java 11+
- Maven 3.6+
- Log4j2 2.20.0

## 動作原理

プロジェクトは Maven プロパティを使用して動的設定を実現します：

1. `-Dmain.prefix` パラメータで Main クラスのプレフィックスを渡す
2. Maven が自動的に完全なクラス名を構築：`com.example.${main.prefix}Main`
3. そのプレフィックスを jar ファイル名として使用：`${main.prefix}.jar`
4. manifest に対応する Main クラスを設定

これにより、新しい Main クラスごとに profile を追加することなく、完全に動的なパッケージング設定を実現します。
