<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>ナビゲーションブック-データ一覧</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body>
  <div class="top-wrapper">
	<!-- 共通ヘッダー -->
	    <header class="top-header header-list">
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
    <main class="list-main">
      <div class="list-card">
        <h1 class="list-title">データ一覧</h1>
		<!-- 検索バー（テーブル右端に揃えて配置） -->
		       <div class="search-bar-wrapper">
		         <div class="search-box">
		           <span class="search-icon" aria-hidden="true">🔍</span>
		           <input type="text"
		                  id="tableSearchInput"
		                  class="search-input"
		                  placeholder="No. または 氏名で検索"
		                  aria-label="No. または 氏名で検索">
		           <button type="button"
		                   id="tableSearchClearBtn"
		                   class="search-clear-btn"
		                   title="検索をクリア"
		                   aria-label="検索をクリア">✖</button>
		         </div>
		       </div>
		<div class="table-scroll-wrapper">
        <table class="data-table" id="naviBookTable">
          <thead>
            <tr>
              <th class="sortable-th" data-col="0">No. <span class="sort-icon">▲</span></th>
              <th>氏名</th>
              <th>操作</th>
              <th class="sortable-th" data-col="3">最終更新日時 <span class="sort-icon">△▽</span></th>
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

			<%-- DBのデータ自体が0件だった場合の表示 --%>
			           <c:if test="${empty naviBookList}">
			             <tr class="empty-row" id="dbEmptyRow">
			               <td colspan="4" class="empty-msg">登録されているデータがありません。</td>
			             </tr>
			           </c:if>

			           <%-- 検索結果が0件だった場合の表示 --%>
			           <tr id="noSearchResultRow" class="empty-row" style="display: none;">
			             <td colspan="4" class="empty-msg">☔ 該当するデータが見つかりませんでした。</td>
			           </tr>
			         </tbody>
			       </table>
			       </div>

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

  <!-- モーダル制御 & ソート処理 & リアルタイム検索用 JavaScript -->
  <script>
    document.addEventListener('DOMContentLoaded', () => {
      // ===== 1. 削除モーダル処理 =====
      const modal = document.getElementById('deleteModal');
      const modalTargetUser = document.getElementById('modalTargetUser');
      const modalDeleteId = document.getElementById('modalDeleteId');
      const modalCancelBtn = document.getElementById('modalCancelBtn');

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
      const noSearchResultRow = document.getElementById('noSearchResultRow');
      const dbEmptyRow = document.getElementById('dbEmptyRow');
      let currentSortCol = 0;
      let isAsc = true;

      sortableHeaders.forEach(th => {
        th.addEventListener('click', () => {
          const colIndex = parseInt(th.dataset.col, 10);
          // empty-row（0件メッセージ行）を除いた全データ行を取得（非表示行も含めて並び替える）
          const rows = Array.from(tbody.querySelectorAll('tr:not(.empty-row)'));
          if (rows.length === 0) return;

          if (currentSortCol === colIndex) {
            isAsc = !isAsc;
          } else {
            currentSortCol = colIndex;
            isAsc = true;
          }

          sortableHeaders.forEach(h => {
            h.querySelector('.sort-icon').textContent = '△▽';
            h.classList.remove('is-sorted');
          });
          th.querySelector('.sort-icon').textContent = isAsc ? '▲' : '▼';
          th.classList.add('is-sorted');

          rows.sort((rowA, rowB) => {
            const textA = rowA.cells[colIndex].textContent.trim();
            const textB = rowB.cells[colIndex].textContent.trim();

            if (colIndex === 0) {
              return isAsc
                ? textA.localeCompare(textB, 'ja', { numeric: true })
                : textB.localeCompare(textA, 'ja', { numeric: true });
            } else {
              return isAsc
                ? textA.localeCompare(textB)
                : textB.localeCompare(textA);
            }
          });

          // 並び替えた行を再配置し、0件メッセージ行は常に末尾に維持する
          rows.forEach(row => tbody.appendChild(row));
          if (noSearchResultRow) {
            tbody.appendChild(noSearchResultRow);
          }
        });
      });

      // ===== 3. リアルタイム検索（絞り込み）処理 =====
      const searchInput = document.getElementById('tableSearchInput');
      const clearBtn = document.getElementById('tableSearchClearBtn');

      // 文字列の正規化（全角英数字→半角、大文字→小文字、全角・半角スペース除去）
      const normalizeText = (str) => {
        return str
          .replace(/[！-～]/g, (s) => String.fromCharCode(s.charCodeAt(0) - 0xFEE0))
          .replace(/[\s\u3000]+/g, '')
          .toLowerCase();
      };

      const filterTable = () => {
        const rawQuery = searchInput.value;
        const normalizedQuery = normalizeText(rawQuery);

        // クリアボタンの活性見た目切り替え
        if (rawQuery.length > 0) {
          clearBtn.classList.add('is-active');
        } else {
          clearBtn.classList.remove('is-active');
        }

        // DB登録データ自体が0件の場合は何もしない
        if (dbEmptyRow) return;

        const dataRows = Array.from(tbody.querySelectorAll('tr:not(.empty-row)'));
        let visibleCount = 0;

        dataRows.forEach(row => {
          const userNumber = normalizeText(row.cells[0].textContent);
          const userName = normalizeText(row.cells[1].textContent);

          // 検索ワードが空、または No. か 氏名 に部分一致すれば表示
          const isMatch = normalizedQuery === '' ||
                          userNumber.includes(normalizedQuery) ||
                          userName.includes(normalizedQuery);

          if (isMatch) {
            row.style.display = '';
            visibleCount++;
          } else {
            row.style.display = 'none';
          }
        });

        // 検索結果が0件なら「該当するデータが見つかりませんでした。」を表示
        if (visibleCount === 0 && normalizedQuery !== '') {
          noSearchResultRow.style.display = '';
        } else {
          noSearchResultRow.style.display = 'none';
        }
      };

      // 入力イベント（リアルタイム検索）
      searchInput.addEventListener('input', filterTable);

      // クリアボタン（✖）クリック時
      clearBtn.addEventListener('click', () => {
        searchInput.value = '';
        filterTable();
        searchInput.focus();
      });
    });
  </script>
</body>
</html>
