<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserReg.aspx.cs" Inherits="Ecommerce.UserReg" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>
    <style>
        /* Reset & base */
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Card container */
        .registration-card {
            background-color: #ffffff;
            padding: 30px 25px;
            border-radius: 10px;
            width: 350px;
            box-sizing: border-box;
        }

        /* Header */
        .registration-card h2 {
            margin-bottom: 20px;
            font-weight: 600;
            color: #333;
            text-align: center;
        }

        /* Form fields */
        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-size: 14px;
            color: #555;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            box-sizing: border-box;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: #999;
        }

        /* Button */
        .btn-submit {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 6px;
            background-color: #333;
            color: #fff;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-submit:hover {
            background-color: #555;
        }

        /* Feedback Label */
        #<%= Label1.ClientID %> {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: green;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="registration-card">
            <h2>User Registration</h2>

            <div class="form-group">
                <label for="TextBox1">Name</label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox2">Permanent Address</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox3">Delivery Address</label>
                <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox4">Phone</label>
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox5">Email</label>
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox6">Pincode</label>
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox7">Username</label>
                <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox8">Password</label>
                <asp:TextBox ID="TextBox8" runat="server" TextMode="Password"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Register" CssClass="btn-submit" />
            
            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
