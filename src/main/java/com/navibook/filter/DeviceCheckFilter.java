package com.navibook.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebFilter("/*")
public class DeviceCheckFilter implements Filter {

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {

		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;

		// 1. 静的リソース（CSS・JS・画像など）はチェックをスキップ
		String uri = req.getRequestURI();
		String contextPath = req.getContextPath();
		String path = uri.substring(contextPath.length());

		if (path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/")) {
			chain.doFilter(request, response);
			return;
		}

		// 2. User-Agentからスマートフォンかどうかを判定
		String userAgent = req.getHeader("User-Agent");
		if (isSmartphone(userAgent)) {
			res.setStatus(HttpServletResponse.SC_FORBIDDEN); // 403 Forbidden
			req.getRequestDispatcher("/WEB-INF/jsp/deviceError.jsp").forward(req, res);
			return;
		}

		// 3. PC・タブレットからのアクセスは通常通り後続の処理へ進む
		chain.doFilter(request, response);
	}

	/**
	 * User-Agent文字列からスマートフォン端末かを判定する
	 * ※Androidタブレット（"Mobile"を含まない）やiPadは許可対象とする
	 */
	private boolean isSmartphone(String userAgent) {
		if (userAgent == null || userAgent.isEmpty()) {
			return false;
		}
		String ua = userAgent.toLowerCase();

		// iPhone / iPod
		if (ua.contains("iphone") || ua.contains("ipod")) {
			return true;
		}
		// Androidスマホ（Android端末のうち "mobile" を含むもの）
		if (ua.contains("android") && ua.contains("mobile")) {
			return true;
		}
		return false;
	}
}
