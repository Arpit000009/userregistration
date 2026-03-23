<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Users List</title>
</head>
<body>

<h2>Users List</h2>

<table border="1" id="userTable">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
    </tr>
</table>

<p id="message"></p>

<script>

fetch("<%= request.getContextPath() %>/listUsers")
    .then(res => res.json())
    .then(data => {

        const users = data.users;

        if (!users || users.length === 0) {
            document.getElementById("message").innerText = "No users found.";
            return;
        }

        const table = document.getElementById("userTable");

        users.forEach(user => {
            const row = table.insertRow();
            row.insertCell(0).innerText = user.id;
            row.insertCell(1).innerText = user.name;
            row.insertCell(2).innerText = user.email;
        });
    })
    .catch(err => {
        console.error(err);
        document.getElementById("message").innerText = "Error loading users.";
    });

</script>

</body>
</html>