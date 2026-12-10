package com.navibook.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.navibook.dao.NaviBookDAO;
import com.navibook.model.NaviBook;

@WebServlet("/list")
public class NaviBookListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. セッションチェック（未ログインならログイン画面へリダイレクト）
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loginStaff") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // 2. DBからデータを全件取得してリクエストスコープにセット
        NaviBookDAO dao = new NaviBookDAO();
        try {
            List<NaviBook> naviBookList = dao.findAll();
            request.setAttribute("naviBookList", naviBookList);

            // 3. 一覧画面（list.jsp）へフォワード
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/list.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("データベースの取得処理中にエラーが発生しました。", e);
        }
    }
}