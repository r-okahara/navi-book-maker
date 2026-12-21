<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <title>ナビゲーションブック-${empty naviBook || naviBook.id == 0 ? '新規作成' : '編集'}</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=5">
</head>
<body>
  <div class="top-wrapper">
	<!-- 共通ヘッダー -->
		    <header class="top-header header-form">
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
    <main class="form-main">
      <div class="form-container">
		<h1 class="form-page-title">
		  ${empty naviBook || naviBook.id == 0 ? '新規作成' : '編集'}
		</h1>

        <%-- サーバー側バリデーションエラー等があれば表示 --%>
        <c:if test="${not empty errorMsg}">
          <div class="error-msg"><c:out value="${errorMsg}" /></div>
        </c:if>

        <form id="naviBookForm" action="${pageContext.request.contextPath}/save" method="post">
          <%-- 編集時用のID（新規時は空） --%>
          <input type="hidden" name="id" value="${naviBook.id}">
          <%-- 9個の支援員メモを合体させて送信するhidden項目 --%>
          <textarea id="combinedStaffMemo" name="staffMemo" style="display:none;"><c:out value="${naviBook.staffMemo}" /></textarea>

          <!-- ==========================================
               第1ブロック：基本情報
               ========================================== -->
          <section class="form-section-card">
            <h2 class="form-section-heading">基本情報</h2>

            <div class="form-split-grid">
              <!-- 左7割：基本情報7項目 -->
              <div class="form-left-col">
                <!-- 1. No.（必須 ＋ 標準項目） -->
                <div class="nb-field">
                  <div class="nb-label-row">
                    <label for="userNumber" class="nb-label">No.</label>
                    <div class="nb-badges">
                      <span class="badge-required">必須</span>
                      <span class="badge-standard">標準項目</span>
                    </div>
                  </div>
                  <input type="text" id="userNumber" name="userNumber" class="nb-input"
                         placeholder="利用者番号" required
                         value="<c:out value='${naviBook.userNumber}' />">
                </div>

				<!-- 2. 氏名（必須 ＋ 標準項目） -->
				               <div class="nb-field">
				                 <div class="nb-label-row">
				                   <label for="userName" class="nb-label">氏名</label>
				                   <div class="nb-badges">
				                     <span class="badge-required">必須</span>
				                     <span class="badge-standard">標準項目</span>
				                   </div>
				                 </div>
				                 <input type="text" id="userName" name="userName" class="nb-input"
				                        placeholder="山田 太郎" required
				                        value="<c:out value='${naviBook.userName}' />">
				               </div>

				               <!-- 3. フリガナ（標準項目のみ） -->
				               <div class="nb-field">
				                 <div class="nb-label-row">
				                   <label for="userKana" class="nb-label">フリガナ</label>
				                   <div class="nb-badges">
				                     <span class="badge-standard">標準項目</span>
				                   </div>
				                 </div>
				                 <input type="text" id="userKana" name="userKana" class="nb-input"
				                        placeholder="ヤマダ タロウ"
				                        value="<c:out value='${naviBook.userKana}' />">
				               </div>

                <!-- 4. 疾患名・障害名（標準項目のみ） -->
                <div class="nb-field">
                  <div class="nb-label-row">
                    <label for="diseaseName" class="nb-label">疾患名・障害名</label>
                    <div class="nb-badges">
                      <span class="badge-standard">標準項目</span>
                    </div>
                  </div>
                  <input type="text" id="diseaseName" name="diseaseName" class="nb-input"
                         value="<c:out value='${naviBook.diseaseName}' />">
                </div>

                <!-- 5. 手帳の種類／等級（標準項目のみ・選択肢に「なし」追加） -->
                <div class="nb-field">
                  <div class="nb-label-row">
                    <label for="handbookType" class="nb-label">手帳の種類／等級</label>
                    <div class="nb-badges">
                      <span class="badge-standard">標準項目</span>
                    </div>
                  </div>
                  <div class="handbook-row">
                    <select id="handbookType" name="handbookType" class="nb-select">
                      <option value="" ${empty naviBook.handbookType ? 'selected' : ''}>手帳の種類を選択</option>
                      <option value="身体障害者手帳" ${naviBook.handbookType == '身体障害者手帳' ? 'selected' : ''}>身体障害者手帳</option>
                      <option value="精神障害者保健福祉手帳" ${naviBook.handbookType == '精神障害者保健福祉手帳' ? 'selected' : ''}>精神障害者保健福祉手帳</option>
                      <option value="療育手帳" ${naviBook.handbookType == '療育手帳' ? 'selected' : ''}>療育手帳</option>
                      <option value="なし" ${naviBook.handbookType == 'なし' ? 'selected' : ''}>なし（申請中含む）</option>
                    </select>
                    <input type="text" id="handbookGrade" name="handbookGrade" class="nb-input handbook-grade-input"
                           placeholder="1級"
                           value="<c:out value='${naviBook.handbookGrade}' />">
                  </div>
                </div>

                <!-- 6. 通院頻度（標準項目のみ） -->
                <div class="nb-field">
                  <div class="nb-label-row">
                    <label for="hospitalFreq" class="nb-label">通院頻度</label>
                    <div class="nb-badges">
                      <span class="badge-standard">標準項目</span>
                    </div>
                  </div>
                  <input type="text" id="hospitalFreq" name="hospitalFreq" class="nb-input"
                         value="<c:out value='${naviBook.hospitalFreq}' />">
                </div>

                <!-- 7. その他・特記事項（任意のまま） -->
                <div class="nb-field">
                  <div class="nb-label-row">
                    <label for="otherNotes" class="nb-label">その他・特記事項</label>
                    <div class="nb-badges">
                      <span class="badge-optional">任意</span>
                    </div>
                  </div>
                  <textarea id="otherNotes" name="otherNotes" class="nb-textarea js-proofread-target" rows="3"
                            placeholder="服薬状況など"><c:out value="${naviBook.otherNotes}" /></textarea>
                </div>
              </div>

              <!-- 右3割：基本情報用 支援員メモ（1つ） -->
              <div class="form-right-col">
                <div class="memo-box memo-box-basic">
                  <label class="memo-label">支援員メモ</label>
                  <textarea class="memo-textarea js-staff-memo"
                            data-memo-key="基本情報"
                            placeholder="入力職員名&#10;引継ぎメモ 等"></textarea>
                </div>
              </div>
            </div>
          </section>
		  <!-- ==========================================
		       第2ブロック：自己理解・配慮シート
		       ========================================== -->
		  <section class="form-section-card">
		    <h2 class="form-section-heading">自己理解・配慮シート</h2>

		    <!-- 1. 得意なこと・セールスポイント（＋右横に支援員メモ1つ目） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <div class="nb-label-block">
		          <span class="nb-label">得意なこと・セールスポイント</span>
		          <span class="nb-sub-label">【作業・業務・強み】</span>
		        </div>
		        <textarea name="strengths" class="nb-textarea js-proofread-target" rows="4"><c:out value="${naviBook.strengths}" /></textarea>
		      </div>
		      <div class="sheet-right">
		        <span class="memo-label">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="得意なこと・セールスポイント"
		                  placeholder="入力職員名&#10;引継ぎメモ 等"></textarea>
		      </div>
		    </div>

		    <!-- 課題サブ見出し -->
		    <div class="sheet-group-header">
		      <span class="nb-label">障害特性に伴う課題と工夫・配慮</span>
		      <span class="nb-sub-label">[苦手なことや課題・工夫ポイント・希望する配慮]</span>
		    </div>

		    <!-- 2. 作業・業務面（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-diamond-label">◆作業・業務面</label>
		        <textarea name="workIssue" class="nb-textarea js-proofread-target" rows="4"><c:out value="${naviBook.workIssue}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="作業・業務面"></textarea>
		      </div>
		    </div>

		    <!-- 3. コミュニケーション・対人面（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-diamond-label">◆コミュニケーション・対人面</label>
		        <textarea name="commIssue" class="nb-textarea  js-proofread-target" rows="4"><c:out value="${naviBook.commIssue}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="コミュニケーション・対人面"></textarea>
		      </div>
		    </div>

		    <!-- 4. 指示の受け方・報告の仕方・業務の進め方（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-diamond-label">◆指示の受け方・報告の仕方・業務の進め方</label>
		        <textarea name="instIssue" class="nb-textarea js-proofread-target" rows="4"><c:out value="${naviBook.instIssue}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="指示の受け方・報告の仕方・業務の進め方"></textarea>
		      </div>
		    </div>

		    <!-- 5. 体調・メンタル面・勤怠の安定に向けて（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-diamond-label">◆体調・メンタル面・勤怠の安定に向けて</label>
		        <textarea name="healthIssue" class="nb-textarea js-proofread-target" rows="4"
		                  placeholder="不調のサインなど"><c:out value="${naviBook.healthIssue}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="体調・メンタル面・勤怠の安定に向けて"></textarea>
		      </div>
		    </div>

		    <!-- 6. その他の希望（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-label" style="margin-bottom: 6px;">その他の希望</label>
		        <textarea name="otherRequests" class="nb-textarea js-proofread-target" rows="4"
		                  placeholder="例：車椅子での移動が困難になるため、雨風の強い日は在宅勤務を希望したい　など"><c:out value="${naviBook.otherRequests}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="その他の希望"></textarea>
		      </div>
		    </div>

		    <!-- 7. 特性上、工夫しても難しいこと（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-label" style="margin-bottom: 6px;">特性上、工夫しても難しいこと</label>
		        <textarea name="difficultTasks" class="nb-textarea js-proofread-target" rows="4"
		                  placeholder="例：階段の昇降、重い荷物は持てない　など"><c:out value="${naviBook.difficultTasks}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="特性上、工夫しても難しいこと"></textarea>
		      </div>
		    </div>

		    <!-- 8. 支援員の所見・コメント（＋右横に支援員メモ） -->
		    <div class="sheet-pair-row">
		      <div class="sheet-left">
		        <label class="nb-label" style="margin-bottom: 6px;">支援員の所見・コメント</label>
		        <textarea name="staffComment" class="nb-textarea  js-proofread-target" rows="4"><c:out value="${naviBook.staffComment}" /></textarea>
		      </div>
		      <div class="sheet-right">
				<span class="memo-label memo-label-narrow">支援員メモ</span>
		        <textarea class="memo-textarea js-staff-memo"
		                  data-memo-key="支援員の所見・コメント"></textarea>
		      </div>
		    </div>
		  </section>
		            <!-- 下部ボタン（Cancel / OK） -->
		            <div class="form-footer-actions">
		              <a id="formCancelBtn" href="${pageContext.request.contextPath}/list" class="form-btn btn-form-cancel">Cancel</a>
		              <button type="submit" class="form-btn btn-form-ok">OK</button>
		            </div>
		          </form>
		        </div>
		      </main>
		    </div>

		    <!-- 支援員メモ合体・復元 & Cancel戻り先制御用 JavaScript -->
			<script>
					      document.addEventListener('DOMContentLoaded', () => {
					        const form = document.getElementById('naviBookForm');
					        const combinedMemoField = document.getElementById('combinedStaffMemo');
					        const memoTextareas = document.querySelectorAll('.js-staff-memo');

				       // 1行入力欄（input / select）でのEnterキーによる誤送信を防止（変換確定の2度押し対策）
					        if (form) {
					          form.addEventListener('keydown', (e) => {
					            if (e.key === 'Enter') {
					              const tag = e.target.tagName.toLowerCase();
					              if (tag !== 'textarea' && tag !== 'button') {
					                e.preventDefault();
					              }
					            }
					          });
					        }

			     // ===== 1. 編集時：DBから取得した staffMemo を9個の欄に復元 =====
		        const rawMemo = combinedMemoField.value;
		        if (rawMemo && rawMemo.trim() !== '') {
		          const sectionRegex = /【([^】]+)】\r?\n([\s\S]*?)(?=\r?\n\r?\n【|$)/g;
		          let match;
		          let matchedCount = 0;

		          while ((match = sectionRegex.exec(rawMemo)) !== null) {
		            const key = match[1].trim();
		            const content = match[2].replace(/\s+$/, '');
		            memoTextareas.forEach(ta => {
		              if (ta.dataset.memoKey === key) {
		                ta.value = content;
		                matchedCount++;
		              }
		            });
		          }

		               // もし【項目名】形式ではない従来のメモが入っていた場合は「基本情報」欄にそのまま復元
		          if (matchedCount === 0 && memoTextareas.length > 0) {
		            memoTextareas[0].value = rawMemo;
		          }
		        }

				 // ===== 2. No.・氏名・フリガナの自動整形関数 =====
				      const userNumberInput = document.getElementById('userNumber');
				      const userNameInput = document.getElementById('userName');
				      const userKanaInput = document.getElementById('userKana');

				       // No.：全角英数字を半角英数字に変換し、前後の空白と先頭の0を削除
				       const formatUserNumber = () => {
				         if (!userNumberInput) return;
				         userNumberInput.value = userNumberInput.value
				           .replace(/[Ａ-Ｚａ-ｚ０-９]/g, (s) => String.fromCharCode(s.charCodeAt(0) - 0xFEE0))
				           .trim()
						   .replace(/^0+(?=[0-9])/, '');
				       };

				       // 氏名・フリガナ：全角スペースや連続スペースを半角スペース1つに統一
				       const formatSpaceToHalf = (inputEl) => {
				         if (!inputEl) return;
				         inputEl.value = inputEl.value
				           .replace(/[\u3000\s]+/g, ' ')
				           .trim();
				       };

				      // 入力欄からフォーカスが外れた時に即座に整形
				      if (userNumberInput) {
				        userNumberInput.addEventListener('blur', formatUserNumber);
				      }
				      if (userNameInput) {
				        userNameInput.addEventListener('blur', () => formatSpaceToHalf(userNameInput));
				      }
				      if (userKanaInput) {
				        userKanaInput.addEventListener('blur', () => formatSpaceToHalf(userKanaInput));
				      }

					  
		         // ===== 3. 文章校正・入力補助ロジック =====
					  const proofreadTargets = document.querySelectorAll('.js-proofread-target');
					  const debounceTimers = new Map();

					  const checkText = (textarea) => {
					    const text = textarea.value;
					    const existingWarning = textarea.parentNode.querySelector('.proofread-warning-box');
					    if (existingWarning) {
					      existingWarning.remove();
					    }
					    if (!text.trim()) return;

					    const warnings = [];

				       //1. 句点（。）ごとの1文の長さチェック（120文字以上で分割を提案）
					    const fullSentences = text.split(/[。\n\r]+/);
					    fullSentences.forEach(s => {
					      const cleanLen = s.replace(/\s+/g, '').length;
					      if (cleanLen >= 120) {
					        warnings.push('💡 1つの文が少し長めです（現在 ' + cleanLen + ' 文字）。途中で「。」を入れて2つの文に分けると伝わりやすくなります。');
					      }
					    });

					         // 誤検知防止用の事前マスク処理（「〜はでない」「〜はできない」「〜には」「〜では」を保護）
					    const safeTextForTypo = text
					      .replace(/は(でな|でき|なく|なか)/g, '■$1')
					      .replace(/には/g, '■■')
					      .replace(/では/g, '■■');

					   // 2. 助詞の直後連続（修正時の消し忘れタイポ検知）
						const typoMatch = text.match(/([一-龠ァ-ヶ0-9０-９a-zA-Zａ-ｚＡ-Ｚぁ-ん]{1,4})(がが|をを|にに|はは|でで|のの|がの|のが|をの|のを|がを|をが|にを|をは|でを|とを|もを)/);
										    if (typoMatch) {
										      warnings.push('⚠️ 「' + typoMatch[0] + '…」のように助詞が連続しています。修正時の消し忘れがないか確認してください。');
										    }

					   // 3. 読点（、）・句点（。）で区切ったフレーズごとの重複チェック
						const clauseReadyText = text.replace(/([るすくぐむぶぬうつますでだたい]が)/g, '$1、');
						const clauses = clauseReadyText.split(/[。、\n\r]+/);
					    const nounPattern = '[一-龠ァ-ヶ0-9０-９a-zA-Zａ-ｚＡ-Ｚ]+';

					    clauses.forEach(clause => {
					      const trimmed = clause.trim();
					      if (!trimmed) return;

					         // 複合助詞と逆接の「が」（〜るが、〜ますが 等）を一時マスク
					      const maskedClause = trimmed
					        .replace(/には/g, '■■')
					        .replace(/では/g, '■■')
					        .replace(/([るすくぐむぶぬうつますでだ])が/g, '$1■');

					         // ① 「を」「は」「で」の重複（間隔4文字以内）
					      const closeParticleRegex = new RegExp('(' + nounPattern + ')(を|は|で)([^、。]{1,4})\\2');
					      const closeParticleMatch = maskedClause.match(closeParticleRegex);
					      if (closeParticleMatch) {
					        const originalSnippet = trimmed.substr(closeParticleMatch.index, closeParticleMatch[0].length);
					        const p = closeParticleMatch[2];

					        let hint = '';
					        if (p === 'を') {
					          hint = '片方を「の」「で」に変えるか、文を2つに分けてみてください。';
					        } else if (p === 'は') {
					          hint = '読点（、）を入れるか、文を分けるとスッキリします。';
					        } else if (p === 'で') {
					          hint = '片方を「にて」「を使って」などに言い換えると読みやすくなります。';
					        }
					        warnings.push('⚠️ 「' + originalSnippet + '…」のように「' + p + '」が重なっています。' + hint);
					      }

					         // ② 「が」の重複（1フレーズ内に2つ以上・直前が漢字/カタカナ/英数字のみ）
					      const gaRegex = new RegExp('(' + nounPattern + 'が)([^、。]*?)(' + nounPattern + 'が)');
					      const gaMatch = maskedClause.match(gaRegex);
					      if (gaMatch) {
					        warnings.push('⚠️ 「' + gaMatch[1] + '…' + gaMatch[3] + '」のように「が」が重なっています。（例：「指示が理解が」→「指示の理解が」）');
					      }

						     // ③  「の」の連続・多用（1フレーズ内に4つ以上・直前が漢字/カタカナ/英数字のみ）
						  				      const noRegex = new RegExp('(' + nounPattern + 'の)([^、。]*?)(' + nounPattern + 'の)([^、。]*?)(' + nounPattern + 'の)([^、。]*?)(' + nounPattern + 'の)');
						  				      const noMatch = maskedClause.match(noRegex);
						  				      if (noMatch) {
						  				        warnings.push('⚠️ 「' + noMatch[1] + '…' + noMatch[3] + '…' + noMatch[5] + '…' + noMatch[7] + '」のように「の」が4回以上続いています。「〜に関する」などに言い換えると読みやすくなります。');
						  				      }
					    });

					   // 4. 打ち間違い・重複言葉チェック
					    if (/(.)\1{3,}/.test(text)) {
					      warnings.push('⚠️ 同じ文字が連続しています。打ち間違いがないか確認してください。');
					    }
					    const dupWordMatch = text.match(/(ですです|ますます|ことこと|ときとき|ものもの)/);
					    if (dupWordMatch) {
					      warnings.push('⚠️ 「' + dupWordMatch[1] + '」のように同じ言葉が重なっています。');
					    }
					    if (/([、，])\1+/.test(text)) {
					      warnings.push('⚠️ 「、」が2回連続で入力されています。');
					    }
					    if (/([。．])\1+/.test(text)) {
					      warnings.push('⚠️ 「。」が2回連続で入力されています。');
					    }

						// 5. 言い換え提案
										    const casualMatch = text.match(/(とか|だったり|みたいな|なんですけど|一番最初|可能となります)/);
										    if (casualMatch) {
										      const word = casualMatch[1];
										      if (word === '一番最初') {
										        warnings.push('💡「一番最初」は意味が重なっています。「最初」または「初め」にするとスッキリします。');
										      } else if (word === '可能となります') {
										        warnings.push('💡「' + word + '」は「〜できます」にすると簡潔な印象になります。');
										      } else {
										        warnings.push('💡「〜' + word + '」は話し言葉に近い表現です。「〜など」に言い換えると丁寧な印象になります。');
										      }
										    }

					         // 重複メッセージをまとめて表示
					         const uniqueWarnings = Array.from(new Set(warnings));
					         if (uniqueWarnings.length > 0) {
					         const warningBox = document.createElement('div');
					         warningBox.className = 'proofread-warning-box';
					         uniqueWarnings.forEach(msg => {
					         const item = document.createElement('div');
					         item.className = 'proofread-msg-item';
					         item.textContent = msg;
					         warningBox.appendChild(item);
					      });
					      textarea.parentNode.appendChild(warningBox);
					    }
					  };

					  proofreadTargets.forEach(textarea => {
					    checkText(textarea);
					    textarea.addEventListener('input', () => {
					      if (debounceTimers.has(textarea)) {
					        clearTimeout(debounceTimers.get(textarea));
					      }
					      const timer = setTimeout(() => checkText(textarea), 500);
					      debounceTimers.set(textarea, timer);
					    });
					  });

					  
					  
				      // ===== 4. 保存（OK）時：自動整形 ＋ 9個のメモ欄を1つの文章に合体して送信 =====
				      form.addEventListener('submit', () => {
				        formatUserNumber();
				        formatSpaceToHalf(userNameInput);
				        formatSpaceToHalf(userKanaInput);

				        const parts = [];
				        memoTextareas.forEach(ta => {
				          const val = ta.value.trim();
				          if (val !== '') {
				            parts.push('【' + ta.dataset.memoKey + '】\n' + val);
				          }
				        });
				        combinedMemoField.value = parts.join('\n\n');
				      });

		        // ===== 5. Cancelボタン：来た画面（一覧 or TOP）へ戻る =====
		        const cancelBtn = document.getElementById('formCancelBtn');
		        const contextPath = '${pageContext.request.contextPath}';
		        const referrer = document.referrer;

		        if (referrer) {
		          if (referrer.includes('/list')) {
		            cancelBtn.href = contextPath + '/list';
		          } else if (referrer.includes('/login') || referrer.includes('/top')) {
		            cancelBtn.href = contextPath + '/login';
		          }
		        }
		      });
		    </script>
		  </body>
		  </html>
