package com.example;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

/**
 * TGPB00100 Main クラス
 */
public class TGPB00100Main {
    private static final Logger logger = LogManager.getLogger(TGPB00100Main.class);

    public static void main(String[] args) {
        logger.info("TGPB00100 起動中...");
        logger.debug("これは TGPB00100 のデバッグ情報です");
        logger.warn("これは TGPB00100 の警告情報です");
        logger.error("これは TGPB00100 のエラー情報です（サンプル）");
        
        System.out.println("TGPB00100 実行完了！");
        logger.info("TGPB00100 実行完了");
    }
}
