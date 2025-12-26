<%@ page language="java" contentType="text/html; charset=UTF-8" isELIgnored="false" %>
<%@ page import= "java.util.List" %>
<%@ page import= "model.Student" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Details</title>
    <style>
        body {
            font-family: Arial, Helvetica, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #9face6);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            background-color: #ffffff;
            padding: 25px 30px;
            border-radius: 10px;
            width: 350px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        h1 {
            color: #333;
            margin-bottom: 20px;
        }

        .info {
            font-size: 16px;
            color: #555;
            margin-bottom: 10px;
        }

        img {
            margin-top: 15px;
            border: 3px solid #6a82fb;
            object-fit: cover;
        }
    </style>
</head>

<body>

    <% List<Student> studentList = (List<Student>)request.getAttribute("students"); %>

    <div class="card">
        <h1>Stored Information</h1>
            <table>
            <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Gender</th>
            </tr>

        <% for(Student std: studentList){  %>
            <tr>
            <td><%=std.getUsername()%></td>
            <td><%=std.getEmail()%></td>
            <td> <%=std.getPhone()%></td>
            <td><%=std.getGender()%></td>
            </tr>
        <%
        }
        %>

        </table>
    <!--
        <div class="info"><strong>Username:</strong> ${username}</div>
        <div class="info"><strong>Email:</strong> ${email}</div>
        <div class="info"><strong>Phone:</strong> ${phone}</div>
        <div class="info"><strong>Gender:</strong> ${gender}</div>

        <img src="${photoPath}"
             width="150" height="150" alt="Student Photo">
             -->
    </div>
</body>
</html>
