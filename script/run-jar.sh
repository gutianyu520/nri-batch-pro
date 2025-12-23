#!/bin/bash

# スクリプトのディレクトリを取得
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/log"

# log ディレクトリが存在しない場合は作成
mkdir -p "${LOG_DIR}"

# 日付を取得（YYYY-MM-DD 形式）
DATE=$(date +%Y-%m-%d)
LOG_FILE="${LOG_DIR}/application-${DATE}.log"

# jar ファイルを検索（スクリプトと同じディレクトリ内）
JAR_FILE=""

# 引数で jar ファイル名が指定されている場合
if [ $# -gt 0 ]; then
    JAR_FILE="${SCRIPT_DIR}/$1"
    if [ ! -f "${JAR_FILE}" ]; then
        echo "エラー: 指定された jar ファイルが見つかりません: ${JAR_FILE}"
        exit 1
    fi
else
    # 引数がない場合、スクリプトディレクトリ内の最初の jar ファイルを使用
    JAR_FILE=$(find "${SCRIPT_DIR}" -maxdepth 1 -name "*.jar" -type f | head -n 1)
    if [ -z "${JAR_FILE}" ]; then
        echo "エラー: jar ファイルが見つかりません。${SCRIPT_DIR} ディレクトリに jar ファイルを配置してください。"
        exit 1
    fi
fi

echo "実行中の jar ファイル: ${JAR_FILE}"
echo "ログファイル: ${LOG_FILE}"
echo "----------------------------------------"

# jar ファイルを実行し、ログをファイルに出力
java -Dfile.encoding=UTF-8 -jar "${JAR_FILE}" >> "${LOG_FILE}" 2>&1

# 実行結果を確認
EXIT_CODE=$?
if [ $EXIT_CODE -eq 0 ]; then
    echo "実行が正常に完了しました。"
else
    echo "エラー: 実行が失敗しました（終了コード: ${EXIT_CODE}）。"
fi

echo "ログファイル: ${LOG_FILE}"
exit $EXIT_CODE

