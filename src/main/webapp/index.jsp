<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Created by IntelliJ IDEA.
  User: USER
  Date: 2025-10-17
  Time: 오전 10:01
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="ko">
<head>
    <title>가제</title>
    <link rel="stylesheet" href="/css/style.css"/>
    <style>
        body {
            margin: 0;
            font-family: 'Pretendard', 'Noto Sans KR', sans-serif;
            background: linear-gradient(135deg, #f7f8fa, #e2e8f0);
            color: #333;
        }

        .main-container {
            max-width: 1100px;
            margin: 100px auto;
            text-align: center;
            padding: 40px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            animation: fadeIn 0.8s ease;
        }

        .main-title {
            font-size: 2.4rem;
            font-weight: 700;
            margin-bottom: 16px;
            background: linear-gradient(90deg, #007bff, #00c9a7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .main-desc {
            font-size: 1.1rem;
            color: #555;
            margin-bottom: 40px;
        }

        .btn-main {
            background: #007bff;
            color: white;
            padding: 14px 36px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.25s ease;
        }

        .btn-main:hover {
            background: #0056d2;
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0, 91, 187, 0.2);
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(10px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>
<%@ include file="/template/header.jspf" %>

<div class="main-container">
    <h1 class="main-title">환영합니다 👋</h1>
    <p class="main-desc">이곳은 프로젝트의 메인 페이지입니다.<br>커뮤니티에서 다양한 소식을 확인해보세요.</p>

    <a href="/article" class="btn-main">커뮤니티</a>
</div>

</body>
</html>
