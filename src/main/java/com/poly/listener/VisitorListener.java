package com.poly.listener;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;

@WebListener
public class VisitorListener implements ServletContextListener, HttpSessionListener {

    // Đường dẫn file lưu số đếm (Thay đổi đường dẫn cho phù hợp máy bạn)
    String filepath = "C:/temp/visitors.txt";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // 1. Đọc số đếm từ file khi ứng dụng khởi động
        ServletContext application = sce.getServletContext();
        Integer visitors = 0;
        try {
            File file = new File(filepath);
            if(file.exists()) {
                BufferedReader reader = new BufferedReader(new FileReader(file));
                String line = reader.readLine();
                if(line != null) visitors = Integer.valueOf(line);
                reader.close();
            }
        } catch (Exception e) { e.printStackTrace(); }

        // Chia sẻ qua application scope
        application.setAttribute("visitors", visitors);
        System.out.println("Website started. Visitors loaded: " + visitors);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // 3. Lưu số đếm vào file khi ứng dụng tắt
        ServletContext application = sce.getServletContext();
        Integer visitors = (Integer) application.getAttribute("visitors");
        try {
            FileWriter writer = new FileWriter(filepath);
            writer.write(String.valueOf(visitors));
            writer.close();
        } catch (Exception e) { e.printStackTrace(); }
        System.out.println("Website stopped. Visitors saved: " + visitors);
    }

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        // 2. Tăng số đếm khi có khách mới (session mới)
        ServletContext application = se.getSession().getServletContext();
        Integer visitors = (Integer) application.getAttribute("visitors");
        if(visitors == null) visitors = 0;

        visitors++;
        application.setAttribute("visitors", visitors);
        System.out.println("New session created. Visitors count: " + visitors);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        // Không yêu cầu xử lý
    }
}
