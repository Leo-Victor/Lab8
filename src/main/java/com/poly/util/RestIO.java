package com.poly.util;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.BufferedReader;
import java.io.IOException;

public class RestIO {
    private static ObjectMapper mapper = new ObjectMapper();

    // Đọc JSON từ Client trả về String
    public static String readJson(HttpServletRequest req) throws IOException {
        req.setCharacterEncoding("utf-8");
        BufferedReader reader = req.getReader();
        String line;
        StringBuilder buffer = new StringBuilder();
        while ((line = reader.readLine()) != null) {
            buffer.append(line);
        }
        reader.close();
        return buffer.toString();
    }

    // Gửi JSON về Client
    public static void writeJson(HttpServletResponse resp, String json) throws IOException {
        resp.setCharacterEncoding("utf-8");
        resp.setContentType("application/json");
        resp.getWriter().print(json);
        resp.getWriter().flush();
    }

    // Đọc JSON từ Client và map vào Java Object
    public static <T> T readObject(HttpServletRequest req, Class<T> clazz) throws IOException {
        String json = RestIO.readJson(req);
        return mapper.readValue(json, clazz);
    }

    // Chuyển Java Object thành JSON và gửi về Client
    public static void writeObject(HttpServletResponse resp, Object data) throws IOException {
        String json = mapper.writeValueAsString(data);
        RestIO.writeJson(resp, json);
    }

    // Gửi phản hồi rỗng (dùng cho PUT/DELETE)
    public static void writeEmptyObject(HttpServletResponse resp) throws IOException {
        RestIO.writeJson(resp, "{}");
    }
}
