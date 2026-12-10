<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!doctype html>
<html lang="ja">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ナビゲーションブック-ログイン</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  </head>
  <body>
    <div class="login">
      <header class="app-header">
        <div class="logo-row">
          <span class="logo-icon">📘</span>
          <span class="logo-main">Navi Book</span>
        </div>
        <span class="logo-sub">ナビゲーションブック</span>
      </header>
      <h1>ログイン</h1>
	  <p class="error-msg">${errorMsg}</p>
	  
	  <form action="${pageContext.request.contextPath}/login" method="post">
	          <div class="form-group">
          <label for="staff-id" class="form-label">職員ID</label>
          <input
            type="text"
            id="staff-id"
            name="staff-id"
            class="form-control"
            autocomplete="username"
            placeholder="例：A12345"
            required
          />
        </div>
        <div class="form-group">
          <label for="password">パスワード</label>
          <input
            type="password"
            id="password"
            name="password"
            class="form-control"
            placeholder="パスワードを入力"
            required
          />
        </div>
        <button type="submit" class="btn-login">ログイン</button>
      </form>
    </div>
  </body>
</html>
