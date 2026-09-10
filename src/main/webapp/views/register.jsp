<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            font-family: Arial, sans-serif;
            color: #ffffff;
            background: #1a1b26;
        }

        .card {
            display: flex;
            width: min(1050px, 100%);
            min-height: 620px;
            overflow: hidden;
            border-radius: 20px;
            background: #242636;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.45);
        }

        .left-panel {
            position: relative;
            flex: 0 0 45%;
            min-height: 620px;
            padding: 35px;
            background:
                linear-gradient(to top, rgba(10, 11, 20, 0.95), rgba(10, 11, 20, 0.2)),
                url("https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=1000&q=85")
                center / cover;
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 4px;
        }

        .slogan {
            position: absolute;
            right: 35px;
            bottom: 38px;
            left: 35px;
            font-size: 42px;
            line-height: 1.1;
        }

        .right-panel {
            flex: 1;
            padding: 55px 70px;
        }

        h2 {
            margin-bottom: 10px;
            font-size: 32px;
        }

        .subtitle {
            margin-bottom: 30px;
            color: #a6a8ba;
            font-size: 14px;
        }

        .error {
            margin-bottom: 18px;
            color: #ff647c;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .name-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        label {
            color: #d9dae5;
            font-size: 13px;
            font-weight: 700;
        }

        input:not([type="checkbox"]) {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #3b3e5a;
            border-radius: 8px;
            outline: none;
            color: #ffffff;
            background: rgba(255, 255, 255, 0.06);
            transition: 0.2s ease;
        }

        input:not([type="checkbox"])::placeholder {
            color: #777b91;
        }

        input:not([type="checkbox"]):focus {
            border-color: #7c3aed;
            box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.2);
        }

        .terms {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #a6a8ba;
            font-size: 13px;
        }

        .terms input {
            accent-color: #7c3aed;
        }

        .terms a,
        .login-link a {
            color: #a78bfa;
            text-decoration: none;
        }

        button {
            margin-top: 8px;
            padding: 14px;
            border: 0;
            border-radius: 8px;
            color: #ffffff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            background: #7c3aed;
            transition: 0.2s ease;
        }

        button:hover {
            background: #6d28d9;
            transform: translateY(-1px);
        }

        .login-link {
            margin-top: 24px;
            color: #a6a8ba;
            font-size: 13px;
            text-align: center;
        }

        @media (max-width: 760px) {
            body {
                padding: 15px;
            }

            .card {
                flex-direction: column;
            }

            .left-panel {
                min-height: 260px;
            }

            .right-panel {
                padding: 40px 25px;
            }
        }

        @media (max-width: 430px) {
            .name-row {
                grid-template-columns: 1fr;
            }

            .slogan {
                font-size: 32px;
            }
        }
    </style>
</head>

<body>
    <main class="card">
        <section class="left-panel">
            <div class="logo">AMU</div>
            <h1 class="slogan">Capturing Moments, Creating Memories</h1>
        </section>

        <section class="right-panel">
            <h2>Đăng ký tài khoản</h2>
            <p class="subtitle">Tạo tài khoản để bắt đầu hành trình của bạn.</p>

            <c:if test="${not empty error}">
                <p class="error">${error}</p>
            </c:if>

            <form action="<c:url value='/register'/>" method="post">
                <div class="name-row">
                    <div class="field">
                        <label for="fullname">First Name</label>
                        <input id="fullname"
                               name="fullname"
                               type="text"
                               placeholder="Nhập tên"
                               required>
                    </div>

                    <div class="field">
                        <label for="username">Last Name</label>
                        <input id="username"
                               name="username"
                               type="text"
                               placeholder="Nhập họ"
                               required>
                    </div>
                </div>

                <div class="field">
                    <label for="email">Email</label>
                    <input id="email"
                           name="email"
                           type="email"
                           placeholder="Nhập email"
                           required>
                </div>

                <div class="field">
                    <label for="password">Mật khẩu</label>
                    <input id="password"
                           name="password"
                           type="password"
                           placeholder="Nhập mật khẩu"
                           required>
                </div>

                <div class="field">
                    <label for="confirmPassword">Nhập lại mật khẩu</label>
                    <input id="confirmPassword"
                           name="confirmPassword"
                           type="password"
                           placeholder="Nhập lại mật khẩu"
                           required>
                </div>

                <label class="terms">
                    <input type="checkbox" required>
                    <span>
                        Tôi đồng ý với
                        <a href="#">điều khoản sử dụng</a>.
                    </span>
                </label>

                <button type="submit">Đăng ký</button>
            </form>

            <p class="login-link">
                Đã có tài khoản?
                <a href="<c:url value='/login'/>">Đăng nhập</a>
            </p>
        </section>
    </main>
</body>
</html>