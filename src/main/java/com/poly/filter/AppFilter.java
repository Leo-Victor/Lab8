package com.poly.filter;

import com.poly.enity.Log;
import com.poly.enity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Date;

@WebFilter("/*")
public class AppFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // QUAN TRỌNG: Nếu là request upload thì cho qua luôn, KHÔNG đọc tham số
        String uri = req.getRequestURI();
        if (uri.contains("/bai2/upload")) {
            chain.doFilter(request, response);
            return;
        }

        chain.doFilter(request, response);
    }
}