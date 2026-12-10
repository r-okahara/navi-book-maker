package com.navibook.servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.navibook.dao.StaffDAO;
import com.navibook.model.Staff;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		// 既存のセッションを取得（なければnullを返す）
				HttpSession session = request.getSession(false);
				
				// ログイン済み（セッションにloginStaffがある）場合はTOPへ
				if (session != null && session.getAttribute("loginStaff") != null) {
					RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/top.jsp");
					dispatcher.forward(request, response);
					return;
				}
				
				// 未ログインの場合はログイン画面へ
				RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/login.jsp");
				dispatcher.forward(request, response);
			}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		// 1. フォームから入力値を受け取る（name属性と合わせる）
		String staffId = request.getParameter("staff-id");
		String password = request.getParameter("password");
		// 2. DAOを使ってDBと照合する		
		StaffDAO dao = new StaffDAO();
		Staff staff =dao.findByLogin(staffId, password);
		// 3. 照合結果によって行き先を振り分ける
				if (staff != null) {
					// ログイン成功：セッションにログイン中の職員情報を保存してTOPへ
					HttpSession session = request.getSession();
					session.setAttribute("loginStaff", staff);

					RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/top.jsp");
					dispatcher.forward(request, response);
				} else {
					// ログイン失敗：エラーメッセージをセットしてログイン画面へ戻す
					request.setAttribute("errorMsg", "職員IDまたはパスワードが違います。");

					RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/login.jsp");
					dispatcher.forward(request, response);
				}
			}
}
