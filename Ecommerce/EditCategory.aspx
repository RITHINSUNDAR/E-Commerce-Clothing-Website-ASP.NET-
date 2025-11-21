<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditCategory.aspx.cs" Inherits="Ecommerce.EditCategory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Categories</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            background-color: #fff;
            padding: 20px 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: 600;
            color: #333;
        }

        /* GridView styling */
        .gridview-wrapper {
            overflow-x: auto;
        }

        #<%= GridView1.ClientID %> {
            width: 100%;
            border-collapse: collapse;
        }

        #<%= GridView1.ClientID %> th, #<%= GridView1.ClientID %> td {
            padding: 10px 12px;
            border-bottom: 1px solid #ddd;
            text-align: left;
            font-size: 14px;
        }

        #<%= GridView1.ClientID %> th {
            background-color: #f2f2f2;
            font-weight: 600;
        }

        #<%= GridView1.ClientID %> tr:hover {
            background-color: #f1f1f1;
        }

        /* Image styling */
        .category-image {
            border-radius: 6px;
            object-fit: cover;
        }

        /* Buttons */
        .gridview-wrapper .edit-button, 
        .gridview-wrapper .delete-button {
            background-color: #333;
            color: #fff;
            padding: 6px 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 13px;
        }

        .gridview-wrapper .edit-button:hover,
        .gridview-wrapper .delete-button:hover {
            background-color: #555;
        }

        /* FileUpload */
        input[type="file"] {
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Edit Categories</h2>
            <div class="gridview-wrapper">
                <asp:GridView ID="GridView1" runat="server" DataKeyNames="Category_Id" AutoGenerateColumns="False"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" 
                    OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" 
                    OnSelectedIndexChanging="GridView1_SelectedIndexChanging" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">

                    <Columns>
                        <asp:CommandField ShowEditButton="True" ButtonType="Button" EditText="Edit" CancelText="Cancel" UpdateText="Update" />
                        <asp:CommandField ShowDeleteButton="True" ButtonType="Button" DeleteText="Delete" />
                        <asp:BoundField DataField="Category_Id" HeaderText="Category ID" />
                        <asp:BoundField DataField="Category_Name" HeaderText="Name" />
                        <asp:BoundField DataField="Category_Description" HeaderText="Description" />

                        <asp:TemplateField HeaderText="Image">
                            <EditItemTemplate>
                                <asp:FileUpload ID="FileUpload1" runat="server" />
                                <br />
                                <asp:Image ID="Image2" runat="server" CssClass="category-image" Height="100px" Width="120px" ImageUrl='<%# Eval("Category_Image") %>' />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" CssClass="category-image" Height="80px" Width="100px" ImageUrl='<%# Eval("Category_Image") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Category_Status" HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
