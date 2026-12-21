<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>ナビゲーションブック-トップページ</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3" />
  
 
</head> 
<body>
  <div class="top-wrapper">
	<!-- 共通ヘッダー -->
	   <header class="top-header header-top">
	     <div class="header-inner">
	       <div class="top-logo">
	         <span class="logo-icon">📘</span>
	         <span class="logo-main">Navi Book</span>
	         <span class="logo-sub">ナビゲーションブック</span>
	       </div>
	       <a href="${pageContext.request.contextPath}/logout" class="logout-link">ログアウト</a>
	     </div>
	   </header>

    <main class="top-main">
  <div class="top-card">
    <p class="top-welcome">お疲れさまです！操作を選んでください</p>
    <a href="${pageContext.request.contextPath}/detail" class="menu-btn">✏️ 新規作成</a>
    <a href="${pageContext.request.contextPath}/list" class="menu-btn">📋 データ一覧</a>
	<!-- カード下部イラスト -->
	       <div class="card-mascot-footer">
	         <img src="${pageContext.request.contextPath}/images/hiyoko.png" alt="" class="card-mascot-img">
	       </div>
  </div>
</main>
  </div>
</body>
</html>
