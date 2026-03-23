<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h2>User Management</h2>

<button onclick="goToRegister()">Register User</button>
<button onclick="goToUsers()">Show Users</button>

<script>
function goToRegister() {
    window.location.href = "register.jsp";
}

function goToUsers() {
    window.location.href = "users.jsp";
}
</script>
</body>
</html>