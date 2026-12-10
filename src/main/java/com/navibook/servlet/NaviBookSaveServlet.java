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

@WebServlet("/save")
public class NaviBookSaveServlet extends HttpServlet {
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

        // 2. パラメータをすべて取得して NaviBook に詰める
        request.setCharacterEncoding("UTF-8");
        String idParam = request.getParameter("id");

        NaviBook book = new NaviBook();
        if (idParam != null && !idParam.trim().isEmpty()) {
            try {
                book.setId(Integer.parseInt(idParam.trim()));
            } catch (NumberFormatException e) {
                book.setId(0);
            }
        }

        book.setUserNumber(request.getParameter("userNumber"));
        book.setUserName(request.getParameter("userName"));
        book.setUserKana(request.getParameter("userKana"));
        book.setDiseaseName(request.getParameter("diseaseName"));
        book.setHandbookType(request.getParameter("handbookType"));
        book.setHandbookGrade(request.getParameter("handbookGrade"));
        book.setHospitalFreq(request.getParameter("hospitalFreq"));
        book.setOtherNotes(request.getParameter("otherNotes"));
        book.setStrengths(request.getParameter("strengths"));
        book.setWorkIssue(request.getParameter("workIssue"));
        book.setCommIssue(request.getParameter("commIssue"));
        book.setInstIssue(request.getParameter("instIssue"));
        book.setHealthIssue(request.getParameter("healthIssue"));
        book.setOtherRequests(request.getParameter("otherRequests"));
        book.setDifficultTasks(request.getParameter("difficultTasks"));
        book.setStaffComment(request.getParameter("staffComment"));
        book.setStaffMemo(request.getParameter("staffMemo"));

        // 3. 必須項目チェック（No. と 氏名）
        if (isBlank(book.getUserNumber()) || isBlank(book.getUserName())) {
            request.setAttribute("errorMsg", "「No.」と「氏名」は必須項目です。入力してください。");
            request.setAttribute("naviBook", book);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/form.jsp");
            dispatcher.forward(request, response);
            return;
        }

        // 4. DBへ保存（idが0なら新規登録、それ以外は更新）
        NaviBookDAO dao = new NaviBookDAO();
        try {
            if (book.getId() == 0) {
                dao.insert(book);
            } else {
                dao.update(book);
            }

            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/saveComplete.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("データの保存処理中にエラーが発生しました。", e);
        }
    }

    private boolean isBlank(String str) {
        return str == null || str.trim().isEmpty();
    }
}
