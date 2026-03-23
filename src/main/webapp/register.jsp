<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
<s:fielderror/>
<meta charset="UTF-8">
<title>Register User</title>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body>
    <h2>Register User</h2>

Name: <input type="text" id="name"><br><br>
Email: <input type="text" id="email"><br><br>
Password: <input type="password" id="password"><br><br>

<button onclick="registerUser()">Register</button>

<p id="message"></p>

<script>
function registerUser() {

    $.ajax({
        url: "<%= request.getContextPath() %>/registerUser",
        method: "POST",
        contentType: "application/x-www-form-urlencoded",
        data: {
            "user.name":     $("#name").val(),
            "user.email":    $("#email").val(),
            "user.password": $("#password").val()
        },
        success: function(data) {
            console.log(JSON.stringify(data));

            if (data.fieldErrors) {
                const fe = data.fieldErrors;
                let errors = "";
                if (fe["user.name"])     errors += "<span style='color:red'>" + fe["user.name"][0]     + "</span><br>";
                if (fe["user.email"])    errors += "<span style='color:red'>" + fe["user.email"][0]    + "</span><br>";
                if (fe["user.password"]) errors += "<span style='color:red'>" + fe["user.password"][0] + "</span><br>";
                $("#message").html(errors);
                return;
            }

            $("#message").css("color", "green").text("User Registered Successfully");
            $("#name").val("");
            $("#email").val("");
            $("#password").val("");
        },
        error: function(err) {
            console.error(err);
            $("#message").css("color", "red").text("Server error. Try again.");
        }
    });
}
</script>
</body>
</html>