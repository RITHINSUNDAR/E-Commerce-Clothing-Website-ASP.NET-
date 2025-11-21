<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminReg.aspx.cs" Inherits="Ecommerce.AdminReg" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Registration</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f0f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .reg-container {
            background: #fff;
            padding: 40px 50px;
            border-radius: 10px;
            width: 100%;
            max-width: 500px;
            box-sizing: border-box;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        .reg-container h2 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: 500;
            color: #333;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            margin-bottom: 6px;
            color: #555;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box;
        }

        .form-group textarea {
            resize: vertical;
            height: 80px;
        }

        .btn-register {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 5px;
            background: #000;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-register:hover {
            background: #333;
        }

        #Label1 {
            display: block;
            text-align: center;
            margin-top: 12px;
            font-size: 14px;
            color: red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="reg-container">
            <h2>Admin Registration</h2>

            <div class="form-group">
                <label for="TextBox1">Name</label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox2">Email</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Email"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox3">Phone</label>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox4">Address</label>
                <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox5">Username</label>
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox6">Password</label>
                <asp:TextBox ID="TextBox6" runat="server" TextMode="Password"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" Text="Register" CssClass="btn-register" OnClick="Button1_Click" />

            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
