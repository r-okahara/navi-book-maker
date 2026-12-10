<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>ナビゲーションブック-データ一覧</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2">
</head>
<body>
  <div class="top-wrapper">
    <!-- 共通ヘッダー -->
    <header class="top-header">
      <div class="top-logo">
        <span class="logo-icon">📘</span>
        <span class="logo-main">Navi Book</span>
        <span class="logo-sub">ナビゲーションブック</span>
      </div>
      <a href="${pageContext.request.contextPath}/logout" class="logout-link">ログアウト</a>
    </header>

    <!-- メインコンテンツ -->
    <main class="list-main">
      <div class="list-card">
        <h1 class="list-title">データ一覧</h1>

        <table class="data-table" id="naviBookTable">
          <thead>
            <tr>
              <th class="sortable-th" data-col="0">No. <span class="sort-icon">⇅</span></th>
              <th>氏名</th>
              <th>操作</th>
              <th class="sortable-th" data-col="3">最終更新日時 <span class="sort-icon">⇅</span></th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="book" items="${naviBookList}">
              <tr>
                <%-- 利用者番号 --%>
                <td><c:out value="${book.userNumber}" /></td>
                <%-- 氏名 --%>
                <td><c:out value="${book.userName}" /></td>
                <%-- 操作ボタン --%>
                <td class="action-cell">
                  <a href="${pageContext.request.contextPath}/detail?id=${book.id}&action=edit" class="action-btn btn-edit">編集</a>
                  <%-- 削除ボタン（クリックでモーダルを開く） --%>
                  <button type="button"
                          class="action-btn btn-delete js-delete-btn"
                          data-id="${book.id}"
                          data-number="<c:out value='${book.userNumber}' />"
                          data-name="<c:out value='${book.userName}' />">削除</button>
                  <a href="${pageContext.request.contextPath}/detail?id=${book.id}&action=preview" class="action-btn btn-export">出力</a>
                </td>
                <%-- 最終更新日時 --%>
                <td><fmt:formatDate value="${book.updatedAt}" pattern="yyyy/MM/dd HH:mm" /></td>
              </tr>
            </c:forEach>

            <%-- データが0件だった場合の表示 --%>
            <c:if test="${empty naviBookList}">
              <tr class="empty-row">
                <td colspan="4" class="empty-msg">登録されているデータがありません。</td>
              </tr>
            </c:if>
          </tbody>
        </table>

        <!-- TOPへ戻るボタン -->
        <div class="list-footer">
          <a href="${pageContext.request.contextPath}/login" class="btn-back">TOPへ戻る</a>
        </div>
      </div>
    </main>
  </div>

  <!-- 削除確認モーダル -->
  <div id="deleteModal" class="delete-modal-overlay" aria-hidden="true">
    <div class="delete-modal-box">
      <h2 class="delete-modal-title">削除しますか？</h2>
      <p class="delete-modal-text">
        <span id="modalTargetUser" class="delete-modal-user"></span>　を<br>
        削除しますか？
      </p>
	  <div class="delete-modal-actions">
	          <button type="button" id="modalCancelBtn" class="delete-modal-btn btn-modal-cancel">Cancel</button>
	          <form action="${pageContext.request.contextPath}/delete" method="post" style="margin: 0;">
	            <input type="hidden" id="modalDeleteId" name="id" value="">
	            <button type="submit" class="delete-modal-btn btn-modal-ok">OK</button>
	          </form>
	        </div>
    </div>
  </div>

  <!-- モーダル制御 & ソート処理用 JavaScript -->
  <script>
    document.addEventListener('DOMContentLoaded', () => {
		// ===== 1. 削除モーダル処理 =====
		const modal = document.getElementById('deleteModal');
		const modalTargetUser = document.getElementById('modalTargetUser');
		const modalDeleteId = document.getElementById('modalDeleteId');
		const modalCancelBtn = document.getElementById('modalCancelBtn');

		// 各行の削除ボタンクリック時
		document.querySelectorAll('.js-delete-btn').forEach(btn => {
		  btn.addEventListener('click', () => {
		    const id = btn.dataset.id;
		    const userNumber = btn.dataset.number;
		    const userName = btn.dataset.name;

		    modalTargetUser.textContent = userNumber + ' ' + userName;
		    modalDeleteId.value = id;
		    modal.classList.add('is-open');
		  });
		});

      // Cancelボタンまたは背景クリックで閉じる
      modalCancelBtn.addEventListener('click', () => {
        modal.classList.remove('is-open');
      });

      modal.addEventListener('click', (e) => {
        if (e.target === modal) {
          modal.classList.remove('is-open');
        }
      });

      // ===== 2. テーブルソート処理（No. と 最終更新日時） =====
      const table = document.getElementById('naviBookTable');
      const tbody = table.querySelector('tbody');
      const sortableHeaders = table.querySelectorAll('.sortable-th');
      let currentSortCol = null;
      let isAsc = true;

      sortableHeaders.forEach(th => {
        th.addEventListener('click', () => {
          const colIndex = parseInt(th.dataset.col, 10);
          // empty-row（データ0件メッセージ）だけのときはソートしない
          const rows = Array.from(tbody.querySelectorAll('tr:not(.empty-row)'));
          if (rows.length === 0) return;

          // 同じ列をクリックしたら昇順・降順を反転、別の列なら昇順スタート
          if (currentSortCol === colIndex) {
            isAsc = !isAsc;
          } else {
            currentSortCol = colIndex;
            isAsc = true;
          }

          // ヘッダーのアイコン表示を更新
          sortableHeaders.forEach(h => {
            h.querySelector('.sort-icon').textContent = '⇅';
            h.classList.remove('is-sorted');
          });
          th.querySelector('.sort-icon').textContent = isAsc ? '▲' : '▼';
          th.classList.add('is-sorted');

          // 行の並び替え
          rows.sort((rowA, rowB) => {
            const textA = rowA.cells[colIndex].textContent.trim();
            const textB = rowB.cells[colIndex].textContent.trim();

            if (colIndex === 0) {
              // No.（利用者番号）は数値比較を優先（文字混在でも自然順で比較）
              return isAsc
                ? textA.localeCompare(textB, 'ja', { numeric: true })
                : textB.localeCompare(textA, 'ja', { numeric: true });
            } else {
              // 最終更新日時（yyyy/MM/dd HH:mm）は文字列比較で正確に時系列ソート可能
              return isAsc
                ? textA.localeCompare(textB)
                : textB.localeCompare(textA);
            }
          });

          // 並び替えた行を再配置
          rows.forEach(row => tbody.appendChild(row));
        });
      });
    });
  </script>
</body>
</html>
