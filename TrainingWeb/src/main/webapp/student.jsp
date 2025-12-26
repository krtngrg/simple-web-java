<!DOCTYPE html>
<html>
<head>
    <title>Student Form</title>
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

        .form-container {
            background-color: #ffffff;
            padding: 25px 30px;
            border-radius: 10px;
            width: 350px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }

        input[type="text"],
        input[type="password"],
        input[type="file"],
        input[type="tel"] {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        .gender-group {
            margin-bottom: 15px;
        }

        .gender-group label {
            font-weight: normal;
            display: inline-block;
            margin-right: 15px;
        }

        input:focus {
            outline: none;
            border-color: #6a82fb;
            box-shadow: 0 0 4px rgba(106, 130, 251, 0.5);
        }

        button {
            width: 100%;
            padding: 10px;
            background-color: #6a82fb;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #5a72e0;
        }
    </style>
</head>

<body>
    <div class="form-container">
        <h1>Student Form</h1>
        <form action="student" method="POST" enctype="multipart/form-data">
            <label>Profile Picture</label>
            <input type="file" name="profileImage" accept="image/*" required>

            <label>Username</label>
            <input type="text" name="username" required>

            <label>Email</label>
            <input type="text" name="email" required>

            <label>Phone Number</label>
            <input type="tel" name="phone" placeholder="e.g. 9876543210" required>

            <label>Gender</label>
            <div class="gender-group">
                <label>
                    <input type="radio" name="gender" value="Male" required> Male
                </label>
                <label>
                    <input type="radio" name="gender" value="Female"> Female
                </label>
                <label>
                    <input type="radio" name="gender" value="Other"> Other
                </label>
            </div>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">Submit</button>
        </form>
    </div>
</body>
</html>
