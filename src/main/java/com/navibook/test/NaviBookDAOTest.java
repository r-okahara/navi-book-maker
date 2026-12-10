package com.navibook.test;

import java.sql.SQLException;
import java.util.List;

import com.navibook.dao.NaviBookDAO;
import com.navibook.model.NaviBook;

public class NaviBookDAOTest {

    public static void main(String[] args) {
        NaviBookDAO dao = new NaviBookDAO();
        int targetId = -1;

        System.out.println("=== NaviBookDAO テスト開始 ===");

        try {
            // 1. 登録（INSERT）テスト
            System.out.println("\n--- 1. 登録テスト ---");
            NaviBook dummy = createDummyNaviBook("TEST-999", "テスト太郎");
            int insertCount = dao.insert(dummy);
            System.out.println("登録件数: " + insertCount + " 件");
            if (insertCount == 1) {
                System.out.println("結果: [OK]");
            } else {
                System.out.println("結果: [NG] 登録に失敗しました");
                return;
            }

            // 2. 全件取得（FIND ALL）テスト & 登録したIDの特定
            System.out.println("\n--- 2. 全件取得テスト ---");
            List<NaviBook> allList = dao.findAll();
            System.out.println("取得全件数: " + allList.size() + " 件");
            for (NaviBook b : allList) {
                if ("TEST-999".equals(b.getUserNumber())) {
                    targetId = b.getId();
                }
            }
            if (targetId != -1) {
                System.out.println("登録データのIDを特定しました: ID = " + targetId);
                System.out.println("結果: [OK]");
            } else {
                System.out.println("結果: [NG] 登録したデータが見つかりません");
                return;
            }

            // 3. 1件取得（FIND BY ID）テスト
            System.out.println("\n--- 3. ID指定1件取得テスト ---");
            NaviBook fetched = dao.findById(targetId);
            if (fetched != null && "テスト太郎".equals(fetched.getUserName())) {
                System.out.println("取得データ -> ID: " + fetched.getId()
                        + ", 名前: " + fetched.getUserName()
                        + ", 更新日時: " + fetched.getUpdatedAt());
                System.out.println("結果: [OK]");
            } else {
                System.out.println("結果: [NG] データの取得または内容に誤りがあります");
            }

            // 4. 更新（UPDATE）テスト
            System.out.println("\n--- 4. 更新テスト ---");
            fetched.setUserName("更新後太郎");
            fetched.setStaffComment("更新テスト完了");
            int updateCount = dao.update(fetched);
            NaviBook updated = dao.findById(targetId);

            if (updateCount == 1 && updated != null && "更新後太郎".equals(updated.getUserName())) {
                System.out.println("更新後データ -> 名前: " + updated.getUserName()
                        + ", コメント: " + updated.getStaffComment()
                        + ", 更新日時: " + updated.getUpdatedAt());
                System.out.println("結果: [OK]");
            } else {
                System.out.println("結果: [NG] 更新が反映されていません");
            }

            // 5. 削除（DELETE）テスト
            System.out.println("\n--- 5. 削除テスト ---");
            int deleteCount = dao.delete(targetId);
            NaviBook afterDelete = dao.findById(targetId);

            if (deleteCount == 1 && afterDelete == null) {
                System.out.println("削除件数: " + deleteCount + " 件（データ消失を確認）");
                System.out.println("結果: [OK]");
                targetId = -1; // 削除完了フラグ
            } else {
                System.out.println("結果: [NG] 削除に失敗しました");
            }

            System.out.println("\n=== すべてのテストが正常に完了しました ===");

        } catch (SQLException e) {
            System.err.println("\n[エラー発生] SQL例外が発生しました:");
            e.printStackTrace();
        } finally {
            // 途中でテストが失敗してデータが残ってしまった場合のクリーンアップ
            if (targetId != -1) {
                try {
                    dao.delete(targetId);
                    System.out.println("（※テスト用ダミーデータをクリーンアップしました）");
                } catch (SQLException e) {
                    System.err.println("（※クリーンアップの削除に失敗しました: ID = " + targetId + "）");
                }
            }
        }
    }

    /**
     * テスト用のダミーEntityを生成するヘルパーメソッド
     */
    private static NaviBook createDummyNaviBook(String userNumber, String userName) {
        NaviBook book = new NaviBook();
        book.setUserNumber(userNumber);
        book.setUserName(userName);
        book.setUserKana("テストタロウ");
        book.setDiseaseName("テスト疾患");
        book.setHandbookType("精神障害者保健福祉手帳");
        book.setHandbookGrade("2級");
        book.setHospitalFreq("月1回");
        book.setOtherNotes("特記事項テスト");
        book.setStrengths("集中力がある");
        book.setWorkIssue("マルチタスクが苦手");
        book.setCommIssue("指示は文章でほしい");
        book.setInstIssue("静かな環境が望ましい");
        book.setHealthIssue("疲れやすい");
        book.setOtherRequests("定期的な面談希望");
        book.setDifficultTasks("電話対応");
        book.setStaffComment("順調に作業を進めています");
        book.setStaffMemo("スタッフ用メモ");
        return book;
    }
}

