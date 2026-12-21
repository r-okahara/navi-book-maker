package com.navibook.dao;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Properties;

import com.navibook.model.Staff;

public class StaffDAO {
	// データベース接続情報
	private static final String DB_URL;
	private static final String DB_USER;
	private static final String DB_PASS;

	static {
		Properties props = new Properties();
		try (InputStream is = StaffDAO.class.getClassLoader().getResourceAsStream("db.properties")) {
			if (is == null) {
				throw new RuntimeException("db.properties が見つかりません。");
			}
			props.load(is);
			DB_URL = props.getProperty("db.url");
			DB_USER = props.getProperty("db.user");
			DB_PASS = props.getProperty("db.password");
		} catch (Exception e) {
			throw new RuntimeException("db.properties の読み込みに失敗しました。", e);
		}
	}

	// ログイン認証用メソッド
	public Staff findByLogin(String staffNo, String pass) {
		Staff staff = null;

		// JDBCドライバの読み込み
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("JDBCドライバを読み込めませんでした", e);
		}

		// SELECT文の準備
		String sql = "SELECT id, staff_no, name, pass FROM staffs WHERE staff_no = ? AND pass = ?";

		// データベースへ接続（Connection / PreparedStatement / ResultSet をすべて自動クローズ）
		try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
				PreparedStatement pStmt = conn.prepareStatement(sql)) {

			pStmt.setString(1, staffNo);
			pStmt.setString(2, pass);

			// SELECT文を実行し、結果表を取得（ResultSet も try-with-resources で確実にクローズ）
			try (ResultSet rs = pStmt.executeQuery()) {
				// 一致した職員が存在した場合、Staffインスタンスを生成
				if (rs.next()) {
					int id = rs.getInt("id");
					String rStaffNo = rs.getString("staff_no");
					String name = rs.getString("name");
					String rPass = rs.getString("pass");

					staff = new Staff(id, rStaffNo, name, rPass);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
		return staff;
	}
}
