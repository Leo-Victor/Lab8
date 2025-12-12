package com.poly.filter;

import jakarta.servlet.*;

import javax.servlet.ServletRequest;
import java.io.IOException;

public class Filter1 implements Filter {


    @Override
    public void doFilter(jakarta.servlet.ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        request.setAttribute("hello", "Tôi là filter 1"); // [cite: 56]
        chain.doFilter((jakarta.servlet.ServletRequest) request, response);
    }

    public void init(FilterConfig config) {}



    public void destroy() {}
}
