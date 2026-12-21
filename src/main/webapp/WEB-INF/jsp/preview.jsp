<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
		<!DOCTYPE html>
		<html lang="ja">

		<head>
			<meta charset="UTF-8">
			<title>ナビゲーションブック-出力プレビュー</title>
			<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=7">
		
		
				<style>
				  /* =========================================================
				     画面プレビュー用：3段階密度クラス（style.css の標準値を基準に調整）
				     ========================================================= */
					 /* 1. ゆったり（density-spacious） */
					 			  #a3SpreadSheet.density-spacious .a4-page {
					 			    gap: 18px;
					 			  }
					 			  #a3SpreadSheet.density-spacious .sheet-sec-bar {
					 			    margin-top: 14px;
					 			  }
					 			  #a3SpreadSheet.density-spacious .sheet-basic-table th,
					 			  #a3SpreadSheet.density-spacious .sheet-basic-table td {
					 			    padding: 9px 11px;
					 			  }
					 			  #a3SpreadSheet.density-spacious .sheet-dynamic-container {
					 			    gap: 18px;
					 			  }
					 			  #a3SpreadSheet.density-spacious .sheet-item-title {
					 			    font-size: 12px;
					 			    padding: 7px 11px;
					 			  }
					 			  #a3SpreadSheet.density-spacious .sheet-item-body {
					 			    font-size: 11.5px;
					 			    line-height: 1.85;
					 			    padding: 12px 11px;
					 			  }

				  /* 2. 標準（density-normal：style.css と同等の基準値） */
				  #a3SpreadSheet.density-normal .a4-page {
				    gap: 9px;
				  }
				  #a3SpreadSheet.density-normal .sheet-sec-bar {
				    margin-top: 6px;
				  }
				  #a3SpreadSheet.density-normal .sheet-basic-table th,
				  #a3SpreadSheet.density-normal .sheet-basic-table td {
				    padding: 5px 9px;
				  }
				  #a3SpreadSheet.density-normal .sheet-dynamic-container {
				    gap: 9px;
				  }
				  #a3SpreadSheet.density-normal .sheet-item-title {
				    font-size: 11.5px;
				    padding: 4px 9px;
				  }
				  #a3SpreadSheet.density-normal .sheet-item-body {
				    font-size: 11px;
				    line-height: 1.48;
				    padding: 6px 9px;
				  }

				  /* 3. コンパクト（density-compact：品格を保ちつつ余白・行間を圧縮） */
				  #a3SpreadSheet.density-compact .a4-page {
				    gap: 5px;
				  }
				  #a3SpreadSheet.density-compact .sheet-sec-bar {
				    margin-top: 3px;
				  }
				  #a3SpreadSheet.density-compact .sheet-basic-table th,
				  #a3SpreadSheet.density-compact .sheet-basic-table td {
				    padding: 3.5px 8px;
				  }
				  #a3SpreadSheet.density-compact .sheet-dynamic-container {
				    gap: 5px;
				  }
				  #a3SpreadSheet.density-compact .sheet-item-title {
				    font-size: 11px;
				    padding: 3px 8px;
				  }
				  #a3SpreadSheet.density-compact .sheet-item-body {
				    font-size: 10.5px;
				    line-height: 1.34;
				    padding: 4px 8px;
				  }

				  /* 見開き時の左右ヘッダー高さを揃えて、上部の緑の線を一直線にする */
				  			  #a3SpreadSheet .sheet-doc-header,
				  			  #a3SpreadSheet .sheet-doc-header-sub {
				  			    height: 30px;
				  			    box-sizing: border-box;
				  			  }
				  
				  
				  /* =========================================================
				     印刷用スタイル
				     ========================================================= */
				  @media print {
				    @page {
				      margin: 5mm;
				    }

				    html, body, .top-wrapper {
				      width: 100% !important;
				      height: auto !important;
				      min-height: 0 !important;
				      margin: 0 !important;
				      padding: 0 !important;
				      background: #ffffff !important;
				    }

				    .no-print {
				      display: none !important;
				    }

				    .preview-main,
				    .preview-viewer-wrapper,
				    .paper-scroll-container {
				      display: block !important;
				      width: 100% !important;
				      padding: 0 !important;
				      margin: 0 !important;
				      overflow: visible !important;
				    }

				    /* A3横（420mm幅）に対して左右ぴったり半分ずつ並べる */
				    #a3SpreadSheet {
				      display: flex !important;
				      flex-direction: row !important;
				      justify-content: space-between !important;
				      align-items: stretch !important;
				      width: 408mm !important;
				      height: 280mm !important;
				      gap: 8mm !important;
				      padding: 0 !important;
				      margin: 0 !important;
				      background: #ffffff !important;
				      box-shadow: none !important;
				      zoom: normal !important;
				    }

				    #a3SpreadSheet .a4-page {
				      width: 200mm !important;
				      height: 280mm !important;
				      min-height: 0 !important;
				      max-height: 280mm !important;
				      padding: 10mm 11mm !important;
				      border: 1px solid #bbbbbb !important;
				      box-shadow: none !important;
				      box-sizing: border-box !important;
				      overflow: hidden !important;
				    }

				    /* 1ページに収まっている時はA4縦1枚の中央にぴったりフィットさせる */
				    #a3SpreadSheet.is-single-page {
				      width: 190mm !important;
				      height: 274mm !important;
				      margin: 0 auto !important;
				      justify-content: center !important;
				    }

				    #a3SpreadSheet.is-single-page .a4-page {
				      width: 190mm !important;
				      height: 274mm !important;
				      max-height: 274mm !important;
				      margin: 0 auto !important;
				    }

				    /* 固定パーツの印刷サイズ */
				    .sheet-doc-title {
				      font-size: 18pt !important;
				    }

				    .sheet-sec-bar {
				      font-size: 12pt !important;
				      margin-top: 4mm !important;
				      margin-bottom: 2mm !important;
				    }

				    .sheet-basic-table {
				      font-size: 11pt !important;
				    }

				    .sheet-user-name {
				      font-size: 13pt !important;
				    }

					/* --- 印刷用：1. ゆったり（density-spacious） --- */
							    #a3SpreadSheet.density-spacious .a4-page {
							      gap: 6.5mm !important;
							    }
							    #a3SpreadSheet.density-spacious .sheet-sec-bar {
							      margin-top: 7mm !important;
							      margin-bottom: 3mm !important;
							    }
							    #a3SpreadSheet.density-spacious .sheet-basic-table th,
							    #a3SpreadSheet.density-spacious .sheet-basic-table td {
							      padding: 4mm 4.5mm !important;
							    }
							    #a3SpreadSheet.density-spacious .sheet-dynamic-container {
							      gap: 6.8mm !important;
							    }
							    #a3SpreadSheet.density-spacious .sheet-item-title {
							      font-size: 11pt !important;
							      padding: 3.2mm 4.5mm !important;
							    }
							    #a3SpreadSheet.density-spacious .sheet-item-body {
							      font-size: 10.5pt !important;
							      line-height: 1.95 !important;
							      padding: 4.5mm 4.5mm !important;
							    }

				    /* --- 印刷用：2. 標準（density-normal：従来の印刷基準値を継承） --- */
				    #a3SpreadSheet.density-normal .a4-page {
				      gap: 3mm !important;
				    }
				    #a3SpreadSheet.density-normal .sheet-basic-table th,
				    #a3SpreadSheet.density-normal .sheet-basic-table td {
				      padding: 2.5mm 3.5mm !important;
				    }
				    #a3SpreadSheet.density-normal .sheet-dynamic-container {
				      gap: 3.5mm !important;
				    }
				    #a3SpreadSheet.density-normal .sheet-item-title {
				      font-size: 10.5pt !important;
				      padding: 2mm 3.5mm !important;
				    }
				    #a3SpreadSheet.density-normal .sheet-item-body {
				      font-size: 10pt !important;
				      line-height: 1.62 !important;
				      padding: 2.5mm 3.5mm !important;
				    }

				    /* --- 印刷用：3. コンパクト（density-compact：9.5pt維持＋行間・余白圧縮） --- */
				    #a3SpreadSheet.density-compact .a4-page {
				      gap: 1.8mm !important;
				    }
				    #a3SpreadSheet.density-compact .sheet-sec-bar {
				      margin-top: 2.5mm !important;
				      margin-bottom: 1mm !important;
				    }
				    #a3SpreadSheet.density-compact .sheet-basic-table th,
				    #a3SpreadSheet.density-compact .sheet-basic-table td {
				      padding: 1.8mm 3mm !important;
				    }
				    #a3SpreadSheet.density-compact .sheet-dynamic-container {
				      gap: 2mm !important;
				    }
				    #a3SpreadSheet.density-compact .sheet-item-title {
				      font-size: 10pt !important;
				      padding: 1.4mm 3mm !important;
				    }
				    #a3SpreadSheet.density-compact .sheet-item-body {
				      font-size: 9.5pt !important;
				      line-height: 1.45 !important;
				      padding: 1.7mm 3mm !important;
				    }
					/* 印刷時も左右ヘッダー高さを揃える */
								    #a3SpreadSheet .sheet-doc-header,
								    #a3SpreadSheet .sheet-doc-header-sub {
								      height: 10mm !important;
								      box-sizing: border-box !important;
								    }
								  }
								</style>

		</head>

		<body>
			<div class="top-wrapper">
				<!-- 共通ヘッダー -->
				    <header class="top-header header-preview no-print">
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
				<main class="preview-main">
					<!-- 上部コントロールパネル（印刷時は非表示） -->
					<section class="preview-control-card no-print">
						<div class="preview-control-grid">
							<!-- 左側：出力内容（丸いチェックボックス9個） -->
							<div class="preview-options-area">
								<div class="preview-options-header">
									<span class="preview-control-title">出力内容（クリックで追加・削除）</span>
									<span class="preview-control-note">※初期状態は標準項目のみ表示</span>
								</div>

								<div class="preview-checkbox-grid">
									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-otherNotes">
										<span class="round-check-circle"></span>
										<span>特記事項</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-strengths">
										<span class="round-check-circle"></span>
										<span>得意なこと</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-workIssue">
										<span class="round-check-circle"></span>
										<span>業務面</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-commIssue">
										<span class="round-check-circle"></span>
										<span>対人面</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-instIssue">
										<span class="round-check-circle"></span>
										<span>指示</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-healthIssue">
										<span class="round-check-circle"></span>
										<span>体調面</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle"
											data-target="sec-otherRequests">
										<span class="round-check-circle"></span>
										<span>その他希望</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle"
											data-target="sec-difficultTasks">
										<span class="round-check-circle"></span>
										<span>難しいこと</span>
									</label>

									<label class="round-check-label">
										<input type="checkbox" class="js-preview-toggle" data-target="sec-staffComment">
										<span class="round-check-circle"></span>
										<span>支援員所見</span>
									</label>
								</div>

								<!-- 文字数カウント・容量メーター -->
								<div id="charMeterBox" class="char-meter-box">
									<span class="char-meter-label">📝 選択項目の文字数：</span>
									<span id="currentCharCount" class="char-meter-num">0</span>
									<span> / <span id="maxCharCount">1000</span> 文字</span>
									<span id="remainingCharMsg" class="char-meter-status">（あと 1000 文字 出力できます）</span>
								</div>
							</div>

							<!-- 右側：3つのアクションボタン -->
							<div class="preview-buttons-area">
								<button type="button" id="printBtn" class="preview-btn btn-print">印刷／PDF出力</button>
								<a href="${pageContext.request.contextPath}/detail?id=${naviBook.id}&action=edit"
									class="preview-btn btn-preview-edit">編集</a>
								<a href="${pageContext.request.contextPath}/list"
									class="preview-btn btn-preview-back">一覧へ戻る</a>
							</div>
						</div>
					</section>

					<!-- プレビュー表示エリア（ズームバー ＋ A4縦×2枚横並び用紙） -->
					<div class="preview-viewer-wrapper">
						<!-- 老眼・拡大確認用ズームバー（印刷時は非表示） -->
						<div class="zoom-toolbar no-print">
							<span class="zoom-toolbar-label">表示サイズ：</span>
							<button type="button" id="zoomOutBtn" class="zoom-btn" title="縮小">－</button>
							<span id="zoomLevelText" class="zoom-level-text">100%</span>
							<button type="button" id="zoomInBtn" class="zoom-btn" title="拡大">＋</button>
							<button type="button" id="zoomResetBtn" class="zoom-reset-btn">100%に戻す</button>
						</div>

						<!-- 用紙スクロール枠 -->
						<div class="paper-scroll-container">
							<!-- A3横（A4縦×2枚横並び）シート本体 -->
							<div id="a3SpreadSheet" class="a3-spread-sheet">


								<!-- ==========================================
                                     左ページ（1枚目：基本情報 ＋ 前半項目）
                                  ========================================== -->
								<div class="a4-page">
									<div class="sheet-doc-header">
										<h1 class="sheet-doc-title">ナビゲーションブック</h1>
									</div>

									<h2 class="sheet-sec-bar">基本情報</h2>
									<table class="sheet-basic-table">
										<tr>
											<th>フリガナ</th>
											<td>
												<c:out value="${naviBook.userKana}" />
											</td>
										</tr>
										<tr>
											<th>氏名</th>
											<td class="sheet-user-name">
												<c:out value="${naviBook.userName}" />
											</td>
										</tr>
										<tr>
											<th>疾患名・障害名</th>
											<td>
												<c:out value="${naviBook.diseaseName}" />
											</td>
										</tr>
										<tr>
											<th>手帳の種類／等級</th>
											<td>
												<c:out value="${naviBook.handbookType}" />
												<c:if test="${not empty naviBook.handbookGrade}">
													　
													<c:out value="${naviBook.handbookGrade}" />
												</c:if>
											</td>
										</tr>
										<tr>
											<th>通院頻度</th>
											<td>
												<c:out value="${naviBook.hospitalFreq}" />
											</td>
										</tr>
									</table>

									<!-- 基本情報グループ内：その他・特記事項（選択時のみ表示） -->
									<div id="sec-otherNotes" class="sheet-dynamic-block is-hidden" data-char-block>
										<div class="sheet-item-title">その他・特記事項</div>
										<div class="sheet-item-body js-count-text"><c:out value="${naviBook.otherNotes}" />
										</div>
									</div>

									<!-- 左ページ（1枚目）の自己理解・配慮情報コンテナ -->
									<div id="leftPageDynamicArea" class="sheet-dynamic-container">
										<!-- 自己理解・配慮情報の見出し帯（残り8項目のうち1つ以上選択された時だけ表示） -->
										<h2 id="selfUnderstandingBar" class="sheet-sec-bar is-hidden">自己理解・配慮情報</h2>


										<!-- 1. 得意なこと・セールスポイント -->
										<div id="sec-strengths" class="sheet-dynamic-block is-hidden" data-char-block>
											<div class="sheet-item-title">得意なこと・セールスポイント【作業・業務・強み】</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.strengths}" />
											</div>
										</div>

										<!-- 2. 作業・業務面 -->
										<div id="sec-workIssue" class="sheet-dynamic-block is-hidden" data-char-block>
											<div class="sheet-item-title">◆作業・業務面（課題・工夫・希望する配慮）</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.workIssue}" />
											</div>
										</div>

										<!-- 3. コミュニケーション・対人面 -->
										<div id="sec-commIssue" class="sheet-dynamic-block is-hidden" data-char-block>
											<div class="sheet-item-title">◆コミュニケーション・対人面（課題・工夫・希望する配慮）</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.commIssue}" />
											</div>
										</div>

										<!-- 4. 指示の受け方・報告の仕方・業務の進め方 -->
										<div id="sec-instIssue" class="sheet-dynamic-block is-hidden" data-char-block>
											<div class="sheet-item-title">◆指示の受け方・報告の仕方・業務の進め方</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.instIssue}" />
											</div>
										</div>

										<!-- 5. 体調・メンタル面・勤怠の安定に向けて -->
										<div id="sec-healthIssue" class="sheet-dynamic-block is-hidden" data-char-block>
											<div class="sheet-item-title">◆体調・メンタル面・勤怠の安定に向けて</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.healthIssue}" />
											</div>
										</div>

										<!-- 6. その他の希望 -->
										<div id="sec-otherRequests" class="sheet-dynamic-block is-hidden"
											data-char-block>
											<div class="sheet-item-title">その他の希望</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.otherRequests}" />
											</div>
										</div>

										<!-- 7. 特性上、工夫しても難しいこと -->
										<div id="sec-difficultTasks" class="sheet-dynamic-block is-hidden"
											data-char-block>
											<div class="sheet-item-title">特性上、工夫しても難しいこと</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.difficultTasks}" />
											</div>
										</div>

										<!-- 8. 支援員の所見・コメント -->
										<div id="sec-staffComment" class="sheet-dynamic-block is-hidden"
											data-char-block>
											<div class="sheet-item-title">支援員の所見・コメント</div>
											<div class="sheet-item-body js-count-text">
												<c:out value="${naviBook.staffComment}" />
											</div>
										</div>
									</div>
								</div><!-- /.a4-page (左ページ閉じ) -->


								<!-- ==========================================
			                      右ページ（2枚目：1枚目に収まりきらない時に自動出現）
			                         ========================================== -->
								<div id="rightA4Page" class="a4-page is-hidden">
									<div class="sheet-doc-header sheet-doc-header-sub">
										<span class="sheet-doc-sub-user">
											<c:out value="${naviBook.userName}" /> 様
										</span>
									</div>
									<div id="rightPageDynamicArea" class="sheet-dynamic-container"></div>
								</div>
							</div><!-- /#a3SpreadSheet -->
						</div><!-- /.paper-scroll-container -->
					</div><!-- /.preview-viewer-wrapper -->
				</main>
			</div><!-- /.top-wrapper -->


			<!-- プレビュー制御用 JavaScript（項目切り替え・文字数カウント・ズーム・印刷） -->
			<script>
				document.addEventListener('DOMContentLoaded', () => {
					      // 文頭・文末の不要な空白や改行を自動除去（HTMLインデント対策）
					      document.querySelectorAll('.js-count-text').forEach(el => {
					        el.textContent = el.textContent.trim();
					      });
					const toggles = document.querySelectorAll('.js-preview-toggle');
					const currentCharEl = document.getElementById('currentCharCount');
					const remainingMsgEl = document.getElementById('remainingCharMsg');
					const charMeterBox = document.getElementById('charMeterBox');

					const leftPage = document.querySelector('.a4-page');
					const leftArea = document.getElementById('leftPageDynamicArea');
					const rightPage = document.getElementById('rightA4Page');
					const rightArea = document.getElementById('rightPageDynamicArea');
					const spreadSheet = document.getElementById('a3SpreadSheet');
					const selfUnderstandingBar = document.getElementById('selfUnderstandingBar');

					const MAX_CHARS = 1000;
					const MAX_CONTENT_HEIGHT = 710; // A4縦1枚の枠内に綺麗に収まる中身の実測高さ上限(px)
					const SPACIOUS_THRESHOLD = 640; // 1枚構成時に「ゆったり」へ切り替える余裕ライン(px)
					const RIGHT_SPACIOUS_THRESHOLD = 460; // 2枚構成時に右ページの余白が広いと判定するライン(px)

					// 将来的な手動切り替え対応用（'auto' | 'spacious' | 'normal' | 'compact'）
					let manualDensityMode = 'auto';

					// 「自己理解・配慮情報」グループに属する8項目のID
					const selfSheetIds = [
						'sec-strengths',
						'sec-workIssue',
						'sec-commIssue',
						'sec-instIssue',
						'sec-healthIssue',
						'sec-otherRequests',
						'sec-difficultTasks',
						'sec-staffComment'
					];

					// 密度クラスを適用するヘルパー関数
					const applyDensityClass = (density) => {
						spreadSheet.classList.remove('density-spacious', 'density-normal', 'density-compact');
						spreadSheet.classList.add('density-' + density);
					};

					// 現在の密度状態で、左ページに収まるかを試行・実測する関数
					const measureLeftPageFit = (density) => {
						applyDensityClass(density);

						// 見出し＋自己理解8項目を一旦左コンテナへ戻し、全自己理解項目を非表示にリセット
						leftArea.appendChild(selfUnderstandingBar);
						selfSheetIds.forEach(id => {
							const el = document.getElementById(id);
							if (el) {
								leftArea.appendChild(el);
								el.classList.add('is-hidden');
							}
						});

						let overflowed = false;
						let maxUsedHeight = 0;

						// 特記事項など左ページ固定要素がある場合の基準高さ
						const otherNotesEl = document.getElementById('sec-otherNotes');
						if (otherNotesEl && !otherNotesEl.classList.contains('is-hidden')) {
							maxUsedHeight = otherNotesEl.offsetTop + otherNotesEl.offsetHeight - leftPage.offsetTop;
						} else if (!selfUnderstandingBar.classList.contains('is-hidden')) {
							maxUsedHeight = selfUnderstandingBar.offsetTop + selfUnderstandingBar.offsetHeight - leftPage.offsetTop;
						}

						toggles.forEach(cb => {
							const targetId = cb.dataset.target;
							if (!cb.checked || !selfSheetIds.includes(targetId)) return;

							const blockEl = document.getElementById(targetId);
							if (!blockEl) return;

							blockEl.classList.remove('is-hidden');
							const usedHeight = blockEl.offsetTop + blockEl.offsetHeight - leftPage.offsetTop;

							if (usedHeight > MAX_CONTENT_HEIGHT) {
								overflowed = true;
							}
							if (usedHeight > maxUsedHeight) {
								maxUsedHeight = usedHeight;
							}
						});

						return {
							fits: !overflowed,
							usedHeight: maxUsedHeight
						};
					};

					// 2枚構成時に左右へ項目を振り分ける関数
					const distributeTwoPages = (density) => {
						applyDensityClass(density);

						leftArea.appendChild(selfUnderstandingBar);
						selfSheetIds.forEach(id => {
							const el = document.getElementById(id);
							if (el) {
								leftArea.appendChild(el);
								el.classList.add('is-hidden');
							}
						});

						let needSecondPage = false;
						let leftSelfItemCount = 0;

						toggles.forEach(cb => {
							const targetId = cb.dataset.target;
							if (!cb.checked || !selfSheetIds.includes(targetId)) return;

							const blockEl = document.getElementById(targetId);
							if (!blockEl) return;

							blockEl.classList.remove('is-hidden');
							const usedHeight = blockEl.offsetTop + blockEl.offsetHeight - leftPage.offsetTop;

							if (needSecondPage || usedHeight > MAX_CONTENT_HEIGHT) {
								needSecondPage = true;
								if (leftSelfItemCount === 0 && rightArea.firstChild !== selfUnderstandingBar) {
									rightArea.insertBefore(selfUnderstandingBar, rightArea.firstChild);
								}
								rightArea.appendChild(blockEl);
							} else {
								leftSelfItemCount++;
							}
						});

						return needSecondPage;
					};

					const updatePreviewAndCount = () => {
						let totalChars = 0;
						let hasSelfSheetItem = false;

						// 1. 「自己理解・配慮情報」の8項目のうち1つ以上チェックされているか先に判定
						toggles.forEach(cb => {
							const targetId = cb.dataset.target;
							if (cb.checked && selfSheetIds.includes(targetId)) {
								hasSelfSheetItem = true;
							}
						});

						// 2. 「自己理解・配慮情報」の見出し帯の表示切替
						if (hasSelfSheetItem) {
							selfUnderstandingBar.classList.remove('is-hidden');
						} else {
							selfUnderstandingBar.classList.add('is-hidden');
						}

						// 3. 全項目の表示状態（特記事項含む）の反映と文字数カウント
						toggles.forEach(cb => {
							const targetId = cb.dataset.target;
							const blockEl = document.getElementById(targetId);
							if (!blockEl) return;

							if (cb.checked) {
								blockEl.classList.remove('is-hidden');
								const textEl = blockEl.querySelector('.js-count-text');
								if (textEl) {
									totalChars += textEl.textContent.replace(/\s+/g, '').length;
								}
							} else {
								blockEl.classList.add('is-hidden');
							}
						});

						// 4. 4ステップの自動最適化判定（手動モード時はその密度を優先）
						let needSecondPage = false;

						if (manualDensityMode !== 'auto') {
							needSecondPage = distributeTwoPages(manualDensityMode);
						} else {
							// 【ステップ1】標準（density-normal）で1枚に収まるか測る
							const normalResult = measureLeftPageFit('normal');

							if (normalResult.fits) {
								// 【ステップ2】1枚に収まり、十分に余白がある場合は「ゆったり」を試す
								if (normalResult.usedHeight <= SPACIOUS_THRESHOLD) {
									const spaciousResult = measureLeftPageFit('spacious');
									if (!spaciousResult.fits) {
										// ゆったりにすると溢れる場合は標準へ戻す
										measureLeftPageFit('normal');
									}
								}
								needSecondPage = false;
							} else {
								// 【ステップ3】標準で少しオーバーする場合は「コンパクト」で1枚フィットを試す
								const compactResult = measureLeftPageFit('compact');

								if (compactResult.fits) {
									needSecondPage = false;
								} else {
									// 【ステップ4】コンパクトでも1枚に収まらない場合は2枚構成へ移行（まず標準で振り分け）
									needSecondPage = distributeTwoPages('normal');

									// 右ページを表示状態にして実測高さをチェック
									rightPage.classList.remove('is-hidden');
									const lastRightChild = rightArea.lastElementChild;
									const rightUsedHeight = lastRightChild
										? (lastRightChild.offsetTop + lastRightChild.offsetHeight - rightPage.offsetTop)
										: 0;

									if (rightUsedHeight > MAX_CONTENT_HEIGHT) {
										// 右ページもあふれる場合のみコンパクトへ調整
										needSecondPage = distributeTwoPages('compact');
									} else if (rightUsedHeight > 0 && rightUsedHeight <= RIGHT_SPACIOUS_THRESHOLD) {
										// 右ページの項目が少なく余白が広い場合はゆったりへ調整
										needSecondPage = distributeTwoPages('spacious');
									}
								}
							}
						}

						// 5. 右ページの表示切替
						if (needSecondPage) {
							rightPage.classList.remove('is-hidden');
							spreadSheet.classList.remove('is-single-page');
						} else {
							rightPage.classList.add('is-hidden');
							spreadSheet.classList.add('is-single-page');
						}

						// 6. 文字数メーターの更新
						currentCharEl.textContent = totalChars;
						const remaining = MAX_CHARS - totalChars;
						const pageInfo = needSecondPage ? '【現在：A4×2ページ構成】' : '【現在：A4×1ページに収まっています】';

						if (remaining >= 0) {
							charMeterBox.classList.remove('is-over');
							remainingMsgEl.textContent = '（あと ' + remaining + ' 文字 出力できます） ' + pageInfo;
						} else {
							charMeterBox.classList.add('is-over');
							remainingMsgEl.textContent = '（⚠ 目安を ' + Math.abs(remaining) + ' 文字オーバーしています）';
						}
					};

					toggles.forEach(cb => {
						cb.addEventListener('change', updatePreviewAndCount);
					});
					updatePreviewAndCount();
					

					// ===== ズーム（拡大・縮小）機能 =====
					const zoomLevelText = document.getElementById('zoomLevelText');
					const zoomInBtn = document.getElementById('zoomInBtn');
					const zoomOutBtn = document.getElementById('zoomOutBtn');
					const zoomResetBtn = document.getElementById('zoomResetBtn');
					let zoomPercent = 100;

					const applyZoom = () => {
						spreadSheet.style.zoom = zoomPercent + '%';
						zoomLevelText.textContent = zoomPercent + '%';
					};

					zoomInBtn.addEventListener('click', () => {
						if (zoomPercent < 150) {
							zoomPercent += 10;
							applyZoom();
						}
					});

					zoomOutBtn.addEventListener('click', () => {
						if (zoomPercent > 70) {
							zoomPercent -= 10;
							applyZoom();
						}
					});

					zoomResetBtn.addEventListener('click', () => {
						zoomPercent = 100;
						applyZoom();
					});

					// ===== 印刷／PDF出力ボタン（1枚ならA4縦、2枚ならA3横を自動指定して印刷） =====
					document.getElementById('printBtn').addEventListener('click', () => {
					  spreadSheet.style.zoom = '';

					  // 1ページか2ページかに合わせて @page の用紙サイズを動的に切り替え
					  let dynamicPageStyle = document.getElementById('dynamicPageSizeStyle');
					  if (!dynamicPageStyle) {
					    dynamicPageStyle = document.createElement('style');
					    dynamicPageStyle.id = 'dynamicPageSizeStyle';
					    document.head.appendChild(dynamicPageStyle);
					  }

					  const isSingle = spreadSheet.classList.contains('is-single-page');
					  dynamicPageStyle.textContent = isSingle
					    ? '@media print { @page { size: A4 portrait; margin: 5mm; } }'
					    : '@media print { @page { size: A3 landscape; margin: 5mm; } }';

					  window.print();

					  if (zoomPercent !== 100) {
					    spreadSheet.style.zoom = zoomPercent + '%';
					  }
					});

					    });
					  </script>
					</body>
					</html>
