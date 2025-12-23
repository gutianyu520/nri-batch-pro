package com.example;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

/**
 * TGPB00200 Main クラス
 */
public class TGPB00200Main {
    private static final Logger logger = LogManager.getLogger(TGPB00200Main.class);

    public static void main(String[] args) {
        logger.info("TGPB00200 起動中...");
        logger.debug("これは TGPB00200 のデバッグ情報です");
        logger.warn("これは TGPB00200 の警告情報です");
        logger.error("これは TGPB00200 のエラー情報です（サンプル）");
        
        System.out.println("TGPB00200 実行完了！");
        logger.info("TGPB00200 実行完了");
    }
}
