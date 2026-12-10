package com.navibook.test;

import com.navibook.dao.StaffDAO;
import com.navibook.model.Staff;

public class StaffDAOTest {
	public static void main(String[] args) {
		StaffDAO dao = new StaffDAO();

		// ① 正常系テスト
		System.out.println("--- テスト1：正しいIDとパスワード ---");
		Staff staff1 = dao.findByLogin("S001", "pass1234");
		if (staff1 != null) {
			System.out.println("成功！取得した職員名：" + staff1.getName());
		} else {
			System.out.println("失敗：データが見つかりませんでした（ID/PassかDB接続を確認）");
		}

		// ② 異常系テスト（わざと間違ったパスワードを入れる）
		System.out.println("\n--- テスト2：間違ったパスワード ---");
		Staff staff2 = dao.findByLogin("001", "wrong_pass");
		if (staff2 == null) {
			System.out.println("成功！正しくnullが返ってきました");
		} else {
			System.out.println("失敗：間違ったパスワードなのにデータが取れてしまいました");
		}
	}
}
