<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>카히스토리 - 중고차 사고이력조회</title>
    <style>
        @import url('https://cdn.jsdelivr.net/gh/orioncactus/pretendard/dist/web/static/pretendard.css');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Pretendard', sans-serif;
        }

        body {
            background-color: #ffffff;
            color: #333;
        }

        /* Header */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 80px;
            border-bottom: 1px solid #f0f0f0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 24px;
            font-weight: 800;
            color: #000;
            text-decoration: none;
        }

        .logo-icon {
            width: 36px;
            height: 36px;
            background-color: #1a6dff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 20px;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 40px;
            align-items: center;
        }

        nav ul li a {
            text-decoration: none;
            color: #555;
            font-size: 16px;
            font-weight: 500;
        }

        .login-btn {
            background-color: #101828;
            color: white;
            padding: 10px 24px;
            border-radius: 20px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
        }

        /* Main Content */
        main {
            text-align: center;
            padding: 100px 20px;
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background-color: #eef4ff;
            color: #1a6dff;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 24px;
        }

        h1 {
            font-size: 56px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 24px;
        }

        h1 span {
            color: #1a6dff;
        }

        .sub-text {
            color: #666;
            font-size: 20px;
            line-height: 1.6;
            margin-bottom: 60px;
        }

        /* Search Container */
        .search-container {
            max-width: 800px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
            padding: 8px;
            border: 1px solid #f0f0f0;
        }

        .search-tabs {
            display: flex;
            border-radius: 16px;
            background-color: #f9fafb;
            margin-bottom: 8px;
        }

        .tab {
            flex: 1;
            padding: 16px;
            font-weight: 600;
            cursor: pointer;
            color: #666;
            border-radius: 16px;
        }

        .tab.active {
            background-color: white;
            color: #000;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .search-input-wrapper {
            display: flex;
            padding: 16px;
            align-items: center;
            gap: 16px;
        }

        .search-input-wrapper input {
            flex: 1;
            border: none;
            font-size: 20px;
            outline: none;
            padding: 8px;
            color: #999;
        }

        .search-btn {
            background-color: #1a6dff;
            color: white;
            padding: 16px 40px;
            border-radius: 12px;
            border: none;
            font-size: 18px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 12px rgba(26, 109, 255, 0.3);
        }

        /* Info Icons */
        .info-icons {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 40px;
            color: #1a6dff;
            font-size: 15px;
            font-weight: 500;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .info-item.grey {
            color: #999;
        }
    </style>
</head>
<body>
    <header>
        <a href="/" class="logo">
            <div class="logo-icon">🚗</div>
            CarHistory
        </a>
        <nav>
            <ul>
                <li><a href="#">사고이력조회</a></li>
                <li><a href="#">침수사고조회</a></li>
                <li><a href="#">폐차사고조회</a></li>
                <li><a href="#">서비스안내</a></li>
                <% if (request.getAttribute("username") != null) { %>
                    <li style="display: flex; align-items: center; gap: 15px;">
                        <span style="font-weight: 600; color: #1a6dff;"><%= request.getAttribute("username") %>님 환영합니다</span>
                        <a href="/logout" style="text-decoration: none; color: #ef4444; font-size: 14px; font-weight: 600; padding: 6px 12px; border: 1px solid #fee2e2; border-radius: 8px; background-color: #fef2f2;">로그아웃</a>
                    </li>
                <% } else { %>
                    <li><a href="/login" class="login-btn">로그인</a></li>
                <% } %>
            </ul>
        </nav>
    </header>

    <main>
        <div class="badge">
            <span class="icon">🛡️</span> 보험개발원 공식 데이터
        </div>
        <h1>
            중고차 살 때 필수,<br>
            <span>카히스토리</span>로 확인하세요
        </h1>
        <p class="sub-text">
            차량번호 하나로 사고이력, 침수여부, 용도변경 등<br>
            숨겨진 과거를 투명하게 공개합니다.
        </p>

        <div class="search-container">
            <div class="search-tabs">
                <div class="tab active">차량번호 조회</div>
                <div class="tab">차대번호 조회</div>
            </div>
            <div class="search-input-wrapper">
                <input type="text" placeholder="예: 123가 4567">
                <button class="search-btn">
                    <span class="icon">🔍</span> 조회하기
                </button>
            </div>
        </div>

        <div class="info-icons">
            <div class="info-item">
                📄 샘플 보고서 보기
            </div>
            <div class="info-item grey">|</div>
            <div class="info-item">
                ✅ 실시간 데이터 업데이트
            </div>
            <div class="info-item">
                ✅ 누적 조회 5,000만 건 돌파
            </div>
        </div>
    </main>
</body>
</html>
