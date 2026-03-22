<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>로그인 - 카히스토리</title>
    <script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>
    <style>
        @import url('https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/static/pretendard.css');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Pretendard', sans-serif;
        }

        body {
            background-color: #f9fafb;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #111827;
        }

        .login-container {
            background-color: #ffffff;
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border-radius: 24px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
            border: 1px solid #f0f0f0;
            text-align: center;
        }

        .logo {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-size: 24px;
            font-weight: 800;
            color: #000;
            text-decoration: none;
            margin-bottom: 32px;
        }

        .logo-icon {
            width: 32px;
            height: 32px;
            background-color: #1a6dff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 18px;
        }

        h2 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        p.description {
            color: #666;
            font-size: 15px;
            margin-bottom: 32px;
        }

        .form-group {
            text-align: left;
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #374151;
        }

        .form-group input {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #d1d5db;
            border-radius: 12px;
            font-size: 16px;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus {
            border-color: #1a6dff;
            box-shadow: 0 0 0 4px rgba(26, 109, 255, 0.1);
        }

        .login-submit-btn {
            width: 100%;
            background-color: #1a6dff;
            color: white;
            padding: 14px;
            border-radius: 12px;
            border: none;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 10px;
            transition: background-color 0.2s;
        }

        .login-submit-btn:hover {
            background-color: #0056e0;
        }

        .footer-links {
            margin-top: 24px;
            font-size: 14px;
            color: #6b7280;
        }

        .footer-links a {
            color: #1a6dff;
            text-decoration: none;
            font-weight: 600;
        }

        .back-to-home {
            margin-top: 20px;
            display: block;
            font-size: 14px;
            color: #9ca3af;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <a href="/" class="logo">
            <div class="logo-icon">🚗</div>
            CarHistory
        </a>
        <h2>로그인</h2>
        <p class="description">서비스 이용을 위해 로그인해주세요.</p>

        <% if (request.getAttribute("error") != null) { %>
            <div style="color: #ef4444; background-color: #fee2e2; padding: 10px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; font-weight: 500;">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="/login" method="post">
            <div class="form-group">
                <label for="username">아이디</label>
                <input type="text" id="username" name="username" placeholder="아이디를 입력하세요" required>
            </div>
            <div class="form-group">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" placeholder="비밀번호를 입력하세요" required>
            </div>
            
            <!-- Cloudflare Turnstile Widget -->
            <div id="turnstile-container" style="display: flex; justify-content: center; margin-bottom: 20px; min-height: 65px;">
                <div class="cf-turnstile" data-sitekey="0x4AAAAAACuFb7UBTRCXPggC"></div>
            </div>
            
            <button type="submit" class="login-submit-btn">로그인하기</button>
        </form>

        <div class="footer-links">
            계정이 없으신가요? <a href="#">회원가입</a>
        </div>
        <a href="/" class="back-to-home">홈으로 돌아가기</a>
    </div>
</body>
</html>
