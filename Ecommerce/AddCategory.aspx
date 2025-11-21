<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="Ecommerce.AddCategory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Category</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background-color: #fff;
            padding: 30px 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            width: 400px;
            box-sizing: border-box;
        }

        .card h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-size: 14px;
        }

        .form-group input[type="text"],
        .form-group input[type="file"] {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            font-size: 14px;
            box-sizing: border-box;
        }

        .form-group input[type="text"]:focus {
            border-color: #999;
        }

        .btn-add {
            width: 100%;
            padding: 12px;
            background-color: #333;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        .btn-add:hover {
            background-color: #555;
            transform: translateY(-2px);
        }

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
        <div class="card">
            <h2>Add Category</h2>

            <div class="form-group">
                <label for="TextBox1">Category Name</label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox2">Category Description</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="FileUpload1">Image</label>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </div>

            <div class="form-group">
                <label for="TextBox3">Status</label>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add" CssClass="btn-add" />

            <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
        </div>
    </form>
</body>
</html>
