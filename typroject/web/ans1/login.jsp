<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="login.css">
    <title>Login Page</title>
</head>

<body>
<div class="loginBox">
    <h2>Login</h2>
    <form> <!-- 添加了action和method属性 -->
        <div class="item">
            <label for="username">Username:</label> <!-- 移动到输入框之前 -->
            <input type="text" id="username" name="username" required>
        </div>
        <div class="item">
            <label for="password">Password:</label> <!-- 移动到输入框之前 -->
            <input type="password" id="password" name="password" required>
        </div>
        <button type="submit" class="btn" onclick="window.location.href='${pageContext.request.contextPath}/ans4/cart.jsp'">Log in</button> <!-- 添加了type属性 -->
        <button type="button" class="btn" onclick="window.location.href='${pageContext.request.contextPath}/ans2/register.jsp'">Sign up</button>
    </form>
</div>
</body>
</html>