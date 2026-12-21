<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>システムエラー | Navi Book</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
  <div class="device-error-wrapper">
    <main class="device-error-card">
      <div class="app-header">
        <div class="logo-row">
          <span class="logo-icon">📘</span>
          <span class="logo-main">Navi Book</span>
        </div>
        <span class="logo-sub">ナビゲーションブック作成システム</span>
      </div>

      <div class="device-error-icon">⚠️</div>
      <h1 class="device-error-title">システムエラーが発生しました</h1>
      <p class="device-error-text">
        申し訳ございません。一時的な問題が発生しました。<br>
        時間をおいて再度お試しください。
      </p>

      <div style="margin-top: 24px;">
        <a href="${pageContext.request.contextPath}/login" class="btn-back">TOPへ戻る</a>
      </div>
    </main>
  </div>
</body>
</html>
