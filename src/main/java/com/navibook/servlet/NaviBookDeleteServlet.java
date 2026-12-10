package com.navibook.servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.navibook.dao.NaviBookDAO;

@WebServlet("/delete")
public class NaviBookDeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. セッションチェック（未ログインならログイン画面へリダイレクト）
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loginStaff") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // 2. リクエストパラメータから削除対象のIDを取得
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/list");
            return;
        }

        // 3. DBから削除を実行し、削除完了画面へフォワード
        NaviBookDAO dao = new NaviBookDAO();
        try {
            int id = Integer.parseInt(idParam);
            dao.delete(id);

            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/deleteComplete.jsp");
            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {
            // 不正なIDが送られた場合は一覧へ戻す
            response.sendRedirect(request.getContextPath() + "/list");
        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("データの削除処理中にエラーが発生しました。", e);
        }
    }
}
