package com.poly.filter;

import jakarta.servlet.*;

import java.io.IOException;

public class Filter2 implements Filter{
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
            throws IOException, ServletException {
        // Đọc dữ liệu từ Filter 1
        String message = (String) req.getAttribute("hello");
        System.out.println("Filter 2 received: " + message);
        chain.doFilter(req, resp);
    }
    public void init(FilterConfig config) {}
    public void destroy() {}
}
