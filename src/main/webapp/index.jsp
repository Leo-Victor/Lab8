<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lab 8 - WebSocket Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .main-card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            background: white;
            overflow: hidden;
            width: 100%;
            max-width: 900px;
        }
        .header-section {
            background: linear-gradient(135deg, #f27125 0%, #d94e09 100%); /* Màu cam FPT */
            color: white;
            padding: 40px 20px;
            text-align: center;
        }
        .nav-card {
            border: 1px solid #eee;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
            height: 100%;
            background: #fff;
        }
        .nav-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            border-color: #f27125;
        }
        .icon-box {
            font-size: 3rem;
            margin-bottom: 20px;
            color: #6c757d;
        }
        .nav-card:hover .icon-box {
            color: #f27125;
        }
        .nav-card h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            font-weight: bold;
        }
        .btn-custom {
            margin-top: 15px;
            border-radius: 20px;
            padding: 8px 25px;
            width: 100%;
        }
        .footer-text {
            text-align: center;
            margin-top: 20px;
            color: #888;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="main-card">
            <div class="header-section">
                <h1 class="mb-2"><i class="fas fa-network-wired"></i> LẬP TRÌNH JAVA 4</h1>
                <p class="mb-0 fs-5">Lab 8: Ứng dụng WebSocket Realtime</p>
            </div>

            <div class="p-5">
                <div class="row g-4">
                    <div class="col-md-6">
                        <div class="nav-card" onclick="window.location.href='websocket-client.jsp'">
                            <div class="icon-box">
                                <i class="fas fa-comment-dots"></i>
                            </div>
                            <h3>Text Chat</h3>
                            <p class="text-muted">
                                Bài 1 & Bài 2<br>
                                Chat văn bản đơn giản, giao diện cơ bản.
                            </p>
                            <a href="websocket-client.jsp" class="btn btn-outline-secondary btn-custom">
                                Truy cập <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="nav-card" onclick="window.location.href='json-chat.jsp'">
                            <div class="icon-box">
                                <i class="fas fa-users-cog"></i>
                            </div>
                            <h3 class="text-primary">JSON Chat Pro</h3>
                            <p class="text-muted">
                                Bài 3 & Bài 4<br>
                                Chat nâng cao, xử lý JSON, đếm người online.
                            </p>
                            <a href="json-chat.jsp" class="btn btn-primary btn-custom">
                                Truy cập <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="footer-text">
            &copy; 2025 FPT Polytechnic - Student Project
        </div>
    </div>

</body>
</html>