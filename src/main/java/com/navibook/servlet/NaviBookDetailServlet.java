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
import com.navibook.model.NaviBook;

@WebServlet("/detail")
public class NaviBookDetailServlet extends HttpServlet {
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

        // 2. パラメータの取得（id と action）
        String idParam = request.getParameter("id");
        String action = request.getParameter("action");

        // 新規作成時（idが渡されていない場合）は空のまま form.jsp へフォワード
        if (idParam == null || idParam.isEmpty()) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/form.jsp");
            dispatcher.forward(request, response);
            return;
        }

        // 3. 編集・出力（プレビュー）時：DBから1件取得
        NaviBookDAO dao = new NaviBookDAO();
        try {
            int id = Integer.parseInt(idParam);
            NaviBook naviBook = dao.findById(id);

            // 対象データが見つからない場合は一覧へ戻す
            if (naviBook == null) {
                response.sendRedirect(request.getContextPath() + "/list");
                return;
            }

            request.setAttribute("naviBook", naviBook);

            // 4. action に応じてフォワード先を振り分け
            String forwardPath;
            if ("preview".equals(action)) {
                // ※出力（プレビュー）画面のJSPファイル名が異なる場合はここを変更してください
                forwardPath = "/WEB-INF/jsp/preview.jsp";
            } else {
                // action=edit の場合（編集画面）
                forwardPath = "/WEB-INF/jsp/form.jsp";
            }

            RequestDispatcher dispatcher = request.getRequestDispatcher(forwardPath);
            dispatcher.forward(request, response);

        } catch (NumberFormatException e) {
            // 不正なIDが指定された場合は一覧へ戻す
            response.sendRedirect(request.getContextPath() + "/list");
        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("データの取得処理中にエラーが発生しました。", e);
        }
    }
}
