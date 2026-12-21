<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>アクセス制限 | Navi Book</title>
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

      <div class="device-error-icon">🚫</div>
      <h1 class="device-error-title">アクセスが制限されています</h1>
      <p class="device-error-text">
        このシステムはPC・タブレット専用です。<br>
        社外持ち出し端末（スマートフォン）からのアクセスは制限されています。
      </p>
    </main>
  </div>
</body>
</html>
