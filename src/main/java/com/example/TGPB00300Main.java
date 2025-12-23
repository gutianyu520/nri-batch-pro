package com.example;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

/**
 * TGPB00300 Main クラス
 */
public class TGPB00300Main {
    private static final Logger logger = LogManager.getLogger(TGPB00300Main.class);

    public static void main(String[] args) {
        logger.info("TGPB00300 起動中...");
        logger.debug("これは TGPB00300 のデバッグ情報です");
        logger.warn("これは TGPB00300 の警告情報です");
        logger.error("これは TGPB00300 のエラー情報です（サンプル）");
        
        System.out.println("TGPB00300 実行完了！");
        logger.info("TGPB00300 実行完了");
    }
}
