<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditProduct.aspx.cs" Inherits="Ecommerce.EditProduct" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Products | Ecommerce Admin</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: "Poppins", sans-serif;
        }

        .card {
            border-radius: 18px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            margin-top: 40px;
        }

        .card-header {
            background: linear-gradient(90deg, #0d6efd, #0dcaf0);
            color: white;
            font-weight: 600;
            text-align: center;
            border-top-left-radius: 18px;
            border-top-right-radius: 18px;
        }

        .gridview th {
            background-color: #0d6efd !important;
            color: white;
            text-align: center;
        }

        .gridview td {
            vertical-align: middle !important;
            text-align: center;
        }

        .btn-edit {
            background-color: #198754;
            color: white;
            border-radius: 6px;
        }

        .btn-delete {
            background-color: #dc3545;
            color: white;
            border-radius: 6px;
        }

        .btn-edit:hover, .btn-delete:hover {
            opacity: 0.9;
        }

        .product-image {
            border-radius: 10px;
            object-fit: cover;
        }

        .file-upload {
            border: 1px solid #ced4da;
            border-radius: 6px;
            padding: 6px;
            width: 100%;
        }

        .success-label {
            text-align: center;
            margin-top: 15px;
            font-weight: 600;
            color: green;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="container">
        <div class="card">
            <div class="card-header">
                <h4 class="mb-0"><i class="bi bi-pencil-square"></i> Edit Products</h4>
            </div>

            <div class="card-body">
                <asp:GridView ID="GridView1" runat="server" 
                    CssClass="table table-striped table-bordered gridview"
                    DataKeyNames="Product_Id"
                    AutoGenerateColumns="False"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    OnRowDeleting="GridView1_RowDeleting"
                    OnRowEditing="GridView1_RowEditing"
                    OnRowUpdating="GridView1_RowUpdating">

                    <Columns>
                        <asp:CommandField ShowEditButton="True" EditText="✏ Edit" ControlStyle-CssClass="btn btn-sm btn-edit" />
                        <asp:CommandField ShowDeleteButton="True" DeleteText="🗑 Delete" ControlStyle-CssClass="btn btn-sm btn-delete" />

                        <asp:BoundField DataField="Name" HeaderText="Name" />
                        <asp:BoundField DataField="Price" HeaderText="Price" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />

                        <asp:TemplateField HeaderText="Image">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" 
                                           ImageUrl='<%# Eval("Image") %>' 
                                           Width="100" Height="100" CssClass="product-image" />
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:Image ID="Image2" runat="server" 
                                           ImageUrl='<%# Eval("Image") %>' 
                                           Width="100" Height="100" CssClass="product-image mb-2" />
                                <br />
                                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="file-upload" />
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Stock" HeaderText="Stock" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                    </Columns>
                </asp:GridView>

                <asp:Label ID="Label1" runat="server" CssClass="success-label"></asp:Label>
            </div>
        </div>
    </form>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
