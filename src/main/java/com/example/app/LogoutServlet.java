package com.example.app;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Cookie cookie = new Cookie("keepLogin", "");
        cookie.setMaxAge(0);
        resp.addCookie(cookie);

        req.getSession().removeAttribute("logonUser"); // 세션에서 사용자 정보 제거 // logonUser라는 이름으로 세션에 저장한 곳은 LoginServlet.java
        resp.sendRedirect("/index");
    }


}
