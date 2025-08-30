<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="project1.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <link rel="stylesheet" href="Content/bootstrap.min.css" />

</head>
<body>
    <form id="form1" runat="server" defaultbutton="btn_login">
       <div class="container d-flex justify-content-center align-items-center" style="height: 100vh;">
            <div class="login-form row border border-danger border-2 p-4">
                <div class="col">
                    <div class="row mb-3 text-center text-danger"><h3>Đăng nhập</h3></div>
                    <div class="row mb-3">
                        <div class="col-md-4"><strong class="text-danger">Username:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_username" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_username" ControlToValidate="txt_username" runat="server" ErrorMessage="Vui lòng nhập thông tin"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4"><strong class="text-danger">Password:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_password" TextMode="Password" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_password" runat="server" ControlToValidate="txt_password" ErrorMessage="Vui lòng nhập thông tin">
                            </asp:RequiredFieldValidator>
                        </div>
                    
                    </div>

                    <div class="row mb-4">
                        <asp:Label ID="txt_message" runat="server" CssClass="fs-6 text-danger" Text=""></asp:Label>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-6 text-center">
                            <asp:Button ID="btn_login" class="btn btn-primary border-primary" Width="100px" runat="server" Text="Đăng nhập" OnClick="btn_login_onclick" />
                        </div>
                        <div class="col-md-6 text-center">
                            <asp:Button ID="btn_signup" class="btn btn-primary bg-danger border-danger" Width="100px" runat="server" Text="Đăng ký" OnClick="btn_signup_click" CausesValidation="false" />
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <script src="Scripts/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>
