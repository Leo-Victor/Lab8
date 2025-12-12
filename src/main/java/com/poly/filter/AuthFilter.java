package com.poly.filter;

import com.poly.enity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

// Chỉ lọc những đường dẫn cần bảo mật
@WebFilter({
        "/admin/*",
        "/account/change-password",
        "/account/edit-profile",
        "/video/like/*",
        "/video/share/*"
})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        String uri = req.getRequestURI();

        // 1. Nếu chưa đăng nhập -> Đá về Login
        if (user == null) {
            // Kiểm tra xem trang đang vào có nằm trong danh sách cần bảo mật không
            // (Logic này đã được @WebFilter lo, nhưng check lại user == null là đủ)
            session.setAttribute("securityUri", uri);
            resp.sendRedirect(req.getContextPath() + "/views/login.jsp?message=Vui long dang nhap!");
            return;
        }

        // 2. Nếu đã đăng nhập NHƯNG đòi vào trang Admin mà không phải Admin
        else if (uri.contains("/admin/") && !user.getAdmin()) {
            // Không cho vào, báo lỗi "Không có quyền"
            resp.sendRedirect(req.getContextPath() + "/views/login.jsp?message=Ban khong co quyen truy cap Admin!");
            return;
        }

        // 3. Hợp lệ -> Cho qua
        chain.doFilter(request, response);
    }

    @Override public void init(FilterConfig filterConfig) throws ServletException {}
    @Override public void destroy() {}
}
