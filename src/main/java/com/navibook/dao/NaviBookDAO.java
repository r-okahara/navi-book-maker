package com.navibook.dao;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import com.navibook.model.NaviBook;


public class NaviBookDAO {

    // 接続情報
	private static final String DB_URL;
	private static final String DB_USER;
	private static final String DB_PASS;
	
	static {
	    Properties props = new Properties();
	    try (InputStream is = NaviBookDAO.class.getClassLoader().getResourceAsStream("db.properties")) {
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
	
    /**
     * データベース接続を取得します。
     */
    private Connection getConnection() throws SQLException {
    	 try {
             Class.forName("com.mysql.cj.jdbc.Driver");
         } catch (ClassNotFoundException e) {
             throw new SQLException("JDBCドライバが見つかりません", e);
         }
    	
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    /**
     * 新規データを登録します。（idはAUTO_INCREMENT、updated_atは現在時刻を自動設定）
     */
    public int insert(NaviBook book) throws SQLException {
        String sql = """
            INSERT INTO navi_books (
                user_number, user_name, user_kana, disease_name,
                handbook_type, handbook_grade, hospital_freq, other_notes,
                strengths, work_issue, comm_issue, inst_issue,
                health_issue, other_requests, difficult_tasks,
                staff_comment, staff_memo, updated_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
            """;

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            setCommonParameters(pstmt, book);
            return pstmt.executeUpdate();
        }
    }

    /**
     * 既存データをID指定で更新します。
     */
    public int update(NaviBook book) throws SQLException {
        String sql = """
            UPDATE navi_books SET
                user_number = ?, user_name = ?, user_kana = ?, disease_name = ?,
                handbook_type = ?, handbook_grade = ?, hospital_freq = ?, other_notes = ?,
                strengths = ?, work_issue = ?, comm_issue = ?, inst_issue = ?,
                health_issue = ?, other_requests = ?, difficult_tasks = ?,
                staff_comment = ?, staff_memo = ?, updated_at = NOW()
            WHERE id = ?
            """;

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            setCommonParameters(pstmt, book);
            pstmt.setInt(18, book.getId());
            return pstmt.executeUpdate();
        }
    }

    /**
     * 指定されたIDのデータを削除します。
     */
    public int delete(int id) throws SQLException {
        String sql = "DELETE FROM navi_books WHERE id = ?";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            return pstmt.executeUpdate();
        }
    }

    /**
     * 指定されたIDのデータを1件取得します。見つからない場合はnullを返します。
     */
    public NaviBook findById(int id) throws SQLException {
        String sql = "SELECT * FROM navi_books WHERE id = ?";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToEntity(rs);
                }
            }
        }
        return null;
    }

    /**
     * 全件のデータを取得します。
     */
    public List<NaviBook> findAll() throws SQLException {
        String sql = "SELECT * FROM navi_books ORDER BY id ASC";
        List<NaviBook> list = new ArrayList<>();

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToEntity(rs));
            }
        }
        return list;
    }

    /**
     * INSERTとUPDATEで共通のパラメータをPreparedStatementにセットします。
     */
    private void setCommonParameters(PreparedStatement pstmt, NaviBook book) throws SQLException {
        pstmt.setString(1, book.getUserNumber());
        pstmt.setString(2, book.getUserName());
        pstmt.setString(3, book.getUserKana());
        pstmt.setString(4, book.getDiseaseName());
        pstmt.setString(5, book.getHandbookType());
        pstmt.setString(6, book.getHandbookGrade());
        pstmt.setString(7, book.getHospitalFreq());
        pstmt.setString(8, book.getOtherNotes());
        pstmt.setString(9, book.getStrengths());
        pstmt.setString(10, book.getWorkIssue());
        pstmt.setString(11, book.getCommIssue());
        pstmt.setString(12, book.getInstIssue());
        pstmt.setString(13, book.getHealthIssue());
        pstmt.setString(14, book.getOtherRequests());
        pstmt.setString(15, book.getDifficultTasks());
        pstmt.setString(16, book.getStaffComment());
        pstmt.setString(17, book.getStaffMemo());
    }

    /**
     * ResultSetの1行をNaviBookエンティティに変換します。
     */
    private NaviBook mapResultSetToEntity(ResultSet rs) throws SQLException {
        NaviBook book = new NaviBook();
        book.setId(rs.getInt("id"));
        book.setUserNumber(rs.getString("user_number"));
        book.setUserName(rs.getString("user_name"));
        book.setUserKana(rs.getString("user_kana"));
        book.setDiseaseName(rs.getString("disease_name"));
        book.setHandbookType(rs.getString("handbook_type"));
        book.setHandbookGrade(rs.getString("handbook_grade"));
        book.setHospitalFreq(rs.getString("hospital_freq"));
        book.setOtherNotes(rs.getString("other_notes"));
        book.setStrengths(rs.getString("strengths"));
        book.setWorkIssue(rs.getString("work_issue"));
        book.setCommIssue(rs.getString("comm_issue"));
        book.setInstIssue(rs.getString("inst_issue"));
        book.setHealthIssue(rs.getString("health_issue"));
        book.setOtherRequests(rs.getString("other_requests"));
        book.setDifficultTasks(rs.getString("difficult_tasks"));
        book.setStaffComment(rs.getString("staff_comment"));
        book.setStaffMemo(rs.getString("staff_memo"));
        book.setUpdatedAt(rs.getTimestamp("updated_at"));

        return book;
    }
}
