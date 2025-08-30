<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="project1.SignUp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
    
    
</head>
<body>
    <form id="form1" runat="server">
        <div class="container d-flex justify-content-center align-items-center" style="height: 100vh;">
            
            <div class="login-form row border border-danger border-2 p-4">
                <div class="col">
                    <div class="row text-center text-danger"><h3>Đăng ký</h3></div>
                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Username:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_username" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_username" CssClass="text-danger fs-6" runat="server" ControlToValidate="txt_username" ErrorMessage="Vui lòng nhập thông tin" SetFocusOnError="True" ></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Password:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_password" TextMode="Password" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_password" CssClass="text-danger" runat="server" ControlToValidate="txt_password" ErrorMessage="vui lòng nhập Password" SetFocusOnError="True" ></asp:RequiredFieldValidator>
                        </div>
                    </div>

                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Xác nhận:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_confirm_password" TextMode="Password" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:CompareValidator ID="cv_confirm_password" CssClass="text-danger" ControlToCompare="txt_password" ControlToValidate="txt_confirm_password" runat="server" ErrorMessage="Mật khẩu không trùng khớp"></asp:CompareValidator>
                        </div>
                    </div>
                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Email:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_email" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_email" runat="server" class="text-danger" ControlToValidate="txt_email" ErrorMessage="vui lòng nhập thông tin" SetFocusOnError="True"></asp:RequiredFieldValidator>          
                        </div>
                    </div>
                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Số điện thoại:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_phonenumber" TextMode="Phone" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_phonenumber" runat="server" CssClass="text-danger" ControlToValidate="txt_phonenumber" ErrorMessage="vui lòng nhập thông tin" SetFocusOnError="True"></asp:RequiredFieldValidator>          
                        </div>
                    </div>
                    <div class="row mt-6">
                        <div class="col-md-4"><strong class="text-danger">Tên:</strong></div>
                        <div class="col-md-8">
                            <asp:TextBox ID="txt_name" class="form-control border-danger" runat="server"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfv_name" runat="server" CssClass="text-danger" ControlToValidate="txt_name" ErrorMessage="vui lòng nhập thông tin" SetFocusOnError="True"></asp:RequiredFieldValidator>          
                        </div>
                    </div>
                    <div class="row mb-4 text-center">
                        <asp:Label ID="txt_message" runat="server" CssClass="fs-6 text-danger" Text=""></asp:Label>
                    </div>
                    <div class="row mt-6">
                        <div class="col-md-6 text-center">
                            <asp:Button ID="btn_login" class="btn btn-primary bg-danger border-danger" Width="100px" runat="server" Text="Đăng nhập" OnClick="btn_login_click" CausesValidation="false" />
                        </div>
                        <div class="col-md-6 text-center" >
                            

                            <asp:Button ID="btn_signup" class="btn btn-primary bg-danger border-danger" Width="100px" runat="server" Text="Đăng ký" OnClick="btn_signup_click"/>
                            
                        </div>
                    </div>

                </div>
            </div>
        </div>

        

    </form>
</body>
</html>
