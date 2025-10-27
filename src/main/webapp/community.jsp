<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
  Created by IntelliJ IDEA.
  User: USER
  Date: 2025-10-21
  Time: 오후 4:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>가제 - 커뮤니티</title>
    <link rel="stylesheet" href="/css/style.css">
    <style>
        body {
            font-family: 'Pretendard', 'Noto Sans KR', sans-serif;
            margin: 0;
            background-color: #f9fafb;
        }
        .main {
            display: flex;
            gap: 1.5rem;
            max-width: 1200px;
            margin: 2rem auto;
            padding: 1rem;
        }
        h4, h3 {
            margin-bottom: 1rem;
            border-left: 4px solid #6366f1;
            padding-left: 8px;
            color: #333;
        }
        ul {
            list-style: none;
            padding-left: 0;
        }
        li a {
            color: #374151;
            text-decoration: none;
        }
        li a:hover {
            color: #2563eb;
        }

        /* 베너 */
        .banner {
            background: linear-gradient(135deg, #6366f1, #a855f7);
            color: white;
            text-align: center;
            padding: 2.5rem 0;
            border-radius: 12px;
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
        }

        /* 네이게이터 */
        .navigator {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        .navigator span {
            font-size: 0.9rem;
            color: #555;
        }
        .navigator button {
            background: #6366f1;
            border: none;
            color: white;
            padding: 0.4rem 0.9rem;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.2s;
        }
        .navigator button:hover {
            background: #4f46e5;
        }

        /* 글 목록 */
        .article-item {
            background: white;
            border-radius: 10px;
            padding: 1rem;
            margin-bottom: 1rem;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            transition: transform 0.15s ease, box-shadow 0.15s ease;
        }
        .article-item:hover {
            transform: translateY(-2px);
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }
        .article-link {
            color: #111827;
            text-decoration: none;
        }
        .article-link:hover {
            text-decoration: underline;
        }
        .article-topic {
            background: #eef2ff;
            color: #4f46e5;
            padding: 2px 6px;
            border-radius: 5px;
            font-size: 0.8rem;
        }

        /* 페이지 링크 */
        .page-link, .active-page-link {
            margin: 0 3px;
            padding: 4px 8px;
            border-radius: 4px;
            text-decoration: none;
            color: #4b5563;
            border: 1px solid #d1d5db;
        }
        .page-link:hover {
            background-color: #e0e7ff;
        }
        .active-page-link {
            background-color: #6366f1;
            color: white;
            font-weight: bold;
        }

        /* 검색창 */
        .input {
            padding: 0.4rem 0.6rem;
            border-radius: 6px;
            border: 1px solid #d1d5db;
            transition: 0.2s;
        }
        .input:focus {
            outline: none;
            border-color: #6366f1;
            box-shadow: 0 0 0 2px rgba(99,102,241,0.3);
        }

        /* 사이드 기본 */
        .main > div:first-child, .main > div:last-child {
            background: #fff;
            border-radius: 10px;
            padding: 1rem;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
        }

        /* 🎨 에디터 초이스 */
        .editor-choice li {
            background: #f3f4f6;
            margin-bottom: 0.6rem;
            padding: 0.5rem 0.6rem;
            border-radius: 8px;
            transition: 0.2s;
        }
        .editor-choice li:hover {
            background: #e0e7ff;
            transform: translateX(3px);
        }
        .editor-choice li a {
            font-size: 0.9rem;
            font-weight: 500;
            color: #111827;
        }

        /* ✒ Top Writers */
        .top-writers ul {
            padding: 0;
        }
        .top-writers li {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            background: #f9fafb;
            margin-bottom: 0.6rem;
            padding: 0.5rem 0.6rem;
            border-radius: 8px;
            transition: 0.2s;
        }
        .top-writers li:hover {
            background: #eef2ff;
            transform: translateX(3px);
        }
        .rank-badge {
            background: #6366f1;
            color: white;
            font-size: 0.75rem;
            font-weight: bold;
            border-radius: 50%;
            width: 22px;
            height: 22px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .writer-id {
            font-weight: 600;
            color: #111827;
        }
        .write-count {
            font-size: 0.85rem;
            color: #6b7280;
        }

    </style>
</head>
<body>
<%@ include file="/template/header.jspf" %>
<div class="main">
    <!-- 🎨 에디터 초이스 -->
    <div style="flex:1">
        <h4>에디터초이스</h4>
        <ul class="editor-choice">
            <c:forEach var="one" items="${top5Likes}">
                <li>
                    <a href="/article?no=${one.no}">${one.title}</a>
                </li>
            </c:forEach>
        </ul>
    </div>

    <!-- 메인 영역 -->
    <div style="flex:4">
        <div class="banner">이미지 배너</div>
        <div class="navigator">
            <span>전체 글수 : <span>${count}</span></span>
            <button onclick="location.href='/community/new'">작성하기</button>
        </div>

        <div>
            <c:forEach items="${articles}" var="one">
                <div class="article-item">
                    <div style="display: flex; justify-content: space-between">
                        <div>
                            <span class="article-topic">${one.topic}</span>
                            <span>${one.writerId}</span>
                            <span>&middot;</span>
                            <span>${one.prettyWroteAt}</span>
                        </div>
                        <div>
                            <span style="font-size: small">👁 ${one.viewCnt}</span>
                            &nbsp;
                            <span style="font-size: small; color:black">🤍 ${one.likeCnt}</span>
                        </div>
                    </div>
                    <div>
                        <a href="/article?no=${one.no}" class="article-link">
                            <span style="font-size: 1.1rem; font-weight: 500">
                                <c:out value="${one.title}"/>
                            </span>
                        </a>
                        <small>💬 ${one.commentCnt}</small>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div style="padding: 1.5rem 0rem; text-align: center">
            <c:forEach var="i" begin="1" end="${lastPage}">
                <a href="/community?page=${i}"
                   class="${page == i ? 'active-page-link':'page-link'} "
                >${i}</a>
            </c:forEach>
        </div>

        <div style="padding : 0.5rem 0rem; text-align: center">

                <div style="padding : 0.5rem 0rem; text-align: center">
                    <form action="/community" method="get" style="display: inline-flex; gap: 8px;">
                        <input type="text" name="keyword" class="input" style="width: 200px"
                               placeholder="커뮤니티 내에서 검색"
                               value="${keyword}"
                        />
                        <button type="submit" class="input" style="padding: 0.4rem 1rem; background: #6366f1; color: white; border: none; border-radius: 6px; cursor: pointer;">
                            검색
                        </button>
                    </form>
                </div>
            </form>
        </div>
    </div>

    <!-- ✒ Top Writers -->
    <div style="flex:1" class="top-writers">
        <h3>Top Writers</h3>
        <ul>
            <c:forEach items="${top5Writer}" var="one" varStatus="status">
                <li>
                    <div class="rank-badge">${status.index + 1}</div>
                    <div>
                        <div class="writer-id">${one.writerId}</div>
                        <div class="write-count">✒ ${one.writeCnt} 글</div>
                    </div>
                </li>
            </c:forEach>
        </ul>
    </div>
</div>
</body>
</html>