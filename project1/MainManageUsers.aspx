<%@ Page Title="" Language="C#" MasterPageFile="~/MainManage.Master" AutoEventWireup="true" CodeBehind="MainManageUsers.aspx.cs" Inherits="project1.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <meta charset="utf-8" />
    <section class="table-data d-flex justify-content-center mt-3">
        
        <div class="custum-table border border-2 border-danger" style="width: 60%;">
            <div class="data-users m-3">
                <div class="row text-center fs-3 mb-2"><strong>User</strong></div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-md-4">Mã tài khoản:</div>
                            <div class="col-md-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_matk" class="form-control" runat="server"></asp:Textbox>
                                  </div>
                                    <asp:RequiredFieldValidator ID="rfv_matk" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_matk" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Gmail:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_gmail" class="form-control" runat="server"></asp:Textbox>                                    
                                  </div>
                                  <asp:RequiredFieldValidator ID="rfv_gmail" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_gmail" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    

                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Username:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_username" class="form-control" runat="server"></asp:Textbox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_username" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_username" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Password:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_password" class="form-control" runat="server"></asp:Textbox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_password" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_password" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Tên:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_ten" class="form-control" runat="server"></asp:Textbox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_ten" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_ten" ErrorMessage="Chưa nhập thông tin" ></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Số điện thoại:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:Textbox type="text" id="txt_sdt" class="form-control" runat="server"></asp:Textbox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_sdt" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_sdt" ErrorMessage="Chưa nhập thông tin" ></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Vai trò:</div>
                            <div class="col-8">
                                <div class="input-group">
                                        <asp:DropDownList ID="ddl_vaitro1" runat="server" CssClass="form-control" AutoPostBack="True"></asp:DropDownList>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_vaitro" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="ddl_vaitro1" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        
                    </div>
                </div>                

                <div class="row text-center">
                    <div class="col-3">
                        <asp:Button ID="btn_them" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Thêm" OnClick="btn_them_click"/>
                    </div>
                    <div class="col-3">
                        <asp:Button ID="btn_xoa" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Xóa" OnClick="btn_xoa_click" CausesValidation="false"/>
                    </div>
                    <div class="col-3">
                        <asp:Button ID="btn_capnhat" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Sửa" OnClick="btn_sua_click" />
                    </div>
                    <div class="col-3">
                        <asp:Button ID="btn_Load" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Load" OnClick="btn_load_click"  CausesValidation="false"/>                      
                    </div>                    
                </div>
                 <div class="row text-center">
                    <asp:Label ID="txt_message" class="text-danger fs-6" runat="server" Text=""></asp:Label>
                 </div>
               
            </div>      
        </div>
    </section>

    <section class="table-data d-flex justify-content-center mt-3">
        <div class="custum-table border border-2 border-danger" style="width: 60%;">
            <div class="data-products m-3">
                <div class="row text-center fs-3 mb-2"><strong>Tìm kiếm</strong></div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Tên khách hàng:</div>
                            <div class="col-8">
                                <asp:Panel runat="server" DefaultButton="btn_find">
                                    <div class="row">
                                        <div class="col-9">
                                            <div class="input-group mb-3">
                                                <asp:TextBox type="text" runat="server" ID="txt_findname" class="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:LinkButton ID="btn_find" class="input-group-text d-flex justify-content-center text-center" Font-Underline="false" runat="server" CausesValidation="false" OnClick="btn_find_click">
                                             <i class="fa-solid fa-magnifying-glass"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </asp:Panel>
                                
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Vai trò:</div>
                            <div class="col-8">
                                <div class="input-group mb-3">
                                    <asp:DropDownList ID="ddl_vaitro" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddl_masp_SelectedIndexChanged"></asp:DropDownList>                                
                                  </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>          
        </div>
        
    </section>

    <section class="sanpham-data container my-2">
        <div class="d-flex justify-content-center text-center">
                <asp:GridView ID="gv_user" BorderWidth="2" runat="server" AutoGenerateColumns="False" Height="417px" Width="1109px"
                    GridLines="Both" CellPadding="4" CellSpacing="0" BorderColor="#CCCCCC" BorderStyle="Solid" OnSelectedIndexChanged="gv_user_SelectedIndexChanged">
                    <Columns>
                        <asp:BoundField DataField="MAKH" HeaderText="Mã tài khoản" />
                        <asp:BoundField DataField="USERNAME" HeaderText="Tên đăng nhập" />
                        <asp:BoundField DataField="PASSWORD" HeaderText="Mật khẩu" />
                        <asp:BoundField DataField="EMAIL" HeaderText="Gmail" />
                        <asp:BoundField DataField="SDT" HeaderText="Số điện thoại" />
                        <asp:BoundField DataField="TENKH" HeaderText="Tên khách hàng" />
                        <asp:BoundField DataField="VAITRO" HeaderText="Vai trò" />
                        <asp:CommandField ShowSelectButton="True"  SelectText="Chọn"/>
                    </Columns>
                </asp:GridView>
            </div>
    </section>
</asp:Content>
