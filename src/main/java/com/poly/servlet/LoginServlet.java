package com.poly.servlet;

import com.poly.DAO.UserDAO;
import com.poly.enity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet({"/login", "/views/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().removeAttribute("user");
            resp.sendRedirect("index.jsp");
        } else {
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 1. Lấy thông tin từ form
        String id = req.getParameter("id");
        String password = req.getParameter("password");
        HttpSession session = req.getSession();

        try {
            // 2. GỌI DATABASE THAY VÌ DATA GIẢ [cite: 16]
            UserDAO dao = new UserDAO();
            User user = dao.findById(id);
            // Lúc này dao sẽ tìm trong bảng Users của bạn.
            // Nếu bạn nhập "teonv", nó sẽ tìm dòng có ID="teonv"

            // 3. Kiểm tra mật khẩu
            if (user != null && user.getPassword().equals(password)) {

                // --- ĐĂNG NHẬP THÀNH CÔNG ---
                session.setAttribute("user", user);

                // Kiểm tra xem có cần quay lại trang bị chặn trước đó không (Bài 3)
                String securityUri = (String) session.getAttribute("securityUri");
                if (securityUri != null && !securityUri.isEmpty()) {
                    session.removeAttribute("securityUri");
                    resp.sendRedirect(securityUri);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/index.jsp");
                }

            } else {
                // --- ĐĂNG NHẬP THẤT BẠI ---
                req.setAttribute("message", "Sai tài khoản hoặc mật khẩu!");
                req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Lỗi kết nối: " + e.getMessage());
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
        }
    }
}