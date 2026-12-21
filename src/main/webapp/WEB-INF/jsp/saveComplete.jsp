<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>ナビゲーションブック-保存完了</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body>
  <div class="top-wrapper">
	<!-- 共通ヘッダー -->
	    <header class="top-header header-complete">
	      <div class="header-inner">
	        <div class="top-logo">
	          <span class="logo-icon">📘</span>
	          <span class="logo-main">Navi Book</span>
	          <span class="logo-sub">ナビゲーションブック</span>
	        </div>
	        <a href="${pageContext.request.contextPath}/logout" class="logout-link">ログアウト</a>
	      </div>
	    </header>

    <!-- メインコンテンツ -->
    <main class="complete-main">
      <div class="complete-card">
        <div class="complete-icon">✔</div>
        <h1 class="complete-message">入力内容を保存しました。</h1>

        <div class="complete-actions">
          <a href="${pageContext.request.contextPath}/list" class="complete-btn btn-to-list">一覧へ戻る</a>
          <a href="${pageContext.request.contextPath}/login" class="complete-btn btn-to-top">TOPへ戻る</a>
        </div>
		<!-- 白カード下部の画像 -->
						<div class="complete-mascot-bottom">
							<img src="${pageContext.request.contextPath}/images/niwatoritohiyoko.png" alt="" class="complete-mascot-img">
						</div>
      </div>
	  
    </main>
  </div>
</body>
</html>
