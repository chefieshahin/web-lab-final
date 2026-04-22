<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .container { max-width: 380px; border: 1px solid #ddd; border-radius: 8px; padding: 20px; }
        label { display: block; margin-top: 12px; font-weight: bold; }
        input {
            width: 100%;
            padding: 8px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            margin-top: 16px;
            padding: 10px 14px;
            border: 0;
            background: #1a73e8;
            color: #fff;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
        }
        .error {
            margin-top: 10px;
            color: #b00020;
            font-size: 14px;
        }
        .hint {
            color: #555;
            font-size: 14px;
            margin-top: 8px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Simple Admin Login</h2>
    <form action="auth" method="post">
        <label for="username">Username</label>
        <input id="username" type="text" name="username" required />

        <label for="password">Password</label>
        <input id="password" type="password" name="password" required />

        <button type="submit">Login</button>
    </form>

    <c:if test="${error != null}">
        <div class="error">${error}</div>
    </c:if>
</div>
</body>
</html>
