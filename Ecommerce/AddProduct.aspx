<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="Ecommerce.AddProduct" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Product | Admin</title>

    <!-- ✅ Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f4f6f9;
            font-family: "Segoe UI", sans-serif;
        }

        .container {
            max-width: 700px;
            margin-top: 60px;
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .form-label {
            font-weight: 500;
        }

        .btn-primary {
            width: 100%;
            padding: 10px;
            font-size: 16px;
        }

        .preview-img {
            width: 100px;
            height: 100px;
            border-radius: 10px;
            object-fit: cover;
            margin-top: 10px;
            border: 1px solid #ddd;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Add New Product</h2>

            <div class="mb-3">
                <label for="DropDownList1" class="form-label">Category</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>

            <div class="mb-3">
                <label for="TextBox2" class="form-label">Product Name</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="TextBox3" class="form-label">Price</label>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Enter price"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="TextBox4" class="form-label">Description</label>
                <asp:TextBox ID="TextBox4" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Enter product description" Rows="3"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="FileUpload1" class="form-label">Product Image</label>
                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
                <img id="previewImg" class="preview-img" src="#" alt="Preview" style="display:none;" />
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label for="TextBox5" class="form-label">Stock Quantity</label>
                    <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" placeholder="Enter stock count"></asp:TextBox>
                </div>

                <div class="col-md-6 mb-3">
                    <label for="TextBox6" class="form-label">Status</label>
                    <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" placeholder="Active / Inactive"></asp:TextBox>
                </div>
            </div>

            <div class="d-grid mt-4">
                <asp:Button ID="Button1" runat="server" Text="Add Product" CssClass="btn btn-primary" OnClick="Button1_Click" />
            </div>

            <div class="text-center mt-3">
                <asp:Label ID="Label1" runat="server" CssClass="text-success fw-semibold"></asp:Label>
            </div>
        </div>
    </form>

    <!-- ✅ Optional JavaScript (Bootstrap + Image Preview) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Live image preview
        document.getElementById('<%= FileUpload1.ClientID %>').addEventListener('change', function (event) {
            const [file] = event.target.files;
            if (file) {
                const preview = document.getElementById('previewImg');
                preview.src = URL.createObjectURL(file);
                preview.style.display = 'block';
            }
        });
    </script>
</body>
</html>
