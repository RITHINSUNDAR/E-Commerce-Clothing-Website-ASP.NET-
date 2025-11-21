<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="Ecommerce.AdminHome" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Home</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 600px;
            margin: 50px auto;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .admin-button {
            display: block;
            padding: 15px 20px;
            background-color: #333;
            color: #fff;
            text-align: center;
            text-decoration: none;
            font-size: 16px;
            font-weight: 500;
            border-radius: 8px;
            transition: background-color 0.3s, transform 0.2s;
            cursor: pointer;
            border: none;
        }

        .admin-button:hover {
            background-color: #555;
            transform: translateY(-2px);
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-weight: 600;
        }
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 32px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Admin Dashboard</h1>

            <asp:LinkButton ID="LinkButton1" runat="server" CssClass="admin-button" PostBackUrl="~/AddCategory.aspx">Add Category</asp:LinkButton>
            <asp:LinkButton ID="LinkButton2" runat="server" CssClass="admin-button" PostBackUrl="~/AddProduct.aspx">Add Product</asp:LinkButton>
            <asp:LinkButton ID="LinkButton3" runat="server" CssClass="admin-button" PostBackUrl="~/EditCategory.aspx">Edit Category</asp:LinkButton>
            <asp:LinkButton ID="LinkButton4" runat="server" CssClass="admin-button" PostBackUrl="~/EditProduct.aspx">Edit Product</asp:LinkButton>
        </div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style2">
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="View FeedBacks" />
                </td>
                <td class="auto-style2"></td>
                <td class="auto-style2"></td>
                <td class="auto-style2"></td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
