<%@ Page Title="" Language="C#" MasterPageFile="~/MainManage.Master" AutoEventWireup="true" CodeBehind="MainManageProducts.aspx.cs" Inherits="project1.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server"  >
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" 
    integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" 
    crossorigin="anonymous" referrerpolicy="no-referrer" />
    <section class="table-data d-flex justify-content-center mt-3">
        <div class="custum-table border border-2 border-danger" style="width: 60%;">
            <div class="data-products m-3">
                <div class="row text-center fs-3 mb-2"><strong>Sản phẩm</strong></div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Mã sản phẩm:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_masp" class="form-control"></asp:TextBox>
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_masp" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_masp" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Tên sản phẩm:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_tensp" class="form-control"></asp:TextBox>
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_tensp" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_tensp" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Hình ảnh:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_hinhanh" class="form-control"></asp:TextBox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_hinhanh" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_hinhanh" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Mô tả:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_mota" class="form-control"></asp:TextBox>
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_mota" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_mota" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Đơn giá:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_dongia" class="form-control"></asp:TextBox>
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_dongia" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_dongia" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Số lượng:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_sl" class="form-control"></asp:TextBox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_sl" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_sl" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row ">
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Mã loại:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:DropDownList ID="ddl_maloai1" runat="server" CssClass="form-control" AutoPostBack="True"></asp:DropDownList>
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_maloai" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="ddl_maloai1" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="row">
                            <div class="col-4">Giới tính:</div>
                            <div class="col-8">
                                <div class="input-group">
                                    <asp:TextBox type="text" runat="server" ID="txt_gioitinh" class="form-control"></asp:TextBox>                                    
                                  </div>
                                <asp:RequiredFieldValidator ID="rfv_gioitinh" CssClass="text-danger fs-6" SetFocusOnError="true" runat="server" ControlToValidate="txt_gioitinh" ErrorMessage="Chưa nhập thông tin"></asp:RequiredFieldValidator>                                    
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row text-center">
                    <div class="col-3">
                        <asp:Button ID="btn_them" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Thêm" OnClick="btn_them_click"/>
                    </div>
                    <div class="col-3">
                        <asp:Button ID="btn_xoa" class="btn btn-primary bg-danger border-danger" Width="40%" runat="server" Text="Xóa" OnClick="btn_xoa_click" />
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
                            <div class="col-4">Tên sản phẩm:</div>
                            <div class="col-8">
                                <%--<div class="row">
                                    <div class="col-9">
                                        <div class="input-group mb-3">
                                            <asp:TextBox type="text" runat="server" ID="txt_findname" class="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-3">
                                        <asp:LinkButton ID="btn_find" class="input-group-text d-flex justify-content-center text-center" Font-Underline="false" runat="server" OnClick="btn_find_click">
                                             <i class="fa-solid fa-magnifying-glass"></i>
                                        </asp:LinkButton>
                                    </div>
                                </div>--%>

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
                            <div class="col-4">Mã loại:</div>
                            <div class="col-8">
                                <div class="input-group mb-3">
                                    <asp:DropDownList ID="ddl_masp" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddl_masp_SelectedIndexChanged"></asp:DropDownList>
                                    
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
                <asp:GridView ID="gv_sanpham" BorderWidth="2" runat="server" AutoGenerateColumns="False" Height="417px" Width="1109px"
                    GridLines="Both" CellPadding="4" CellSpacing="0" BorderColor="#CCCCCC" BorderStyle="Solid" OnSelectedIndexChanged="gv_sanpham_SelectedIndexChanged">
                    <Columns>


                        <asp:BoundField DataField="MASP" HeaderText="Mã sản phẩm" />
                        <asp:BoundField DataField="TENSP" HeaderText="Tên sản phẩm" />
                        <asp:TemplateField HeaderText="Hình ảnh">
                            <ItemTemplate>
                                <asp:Image ID="imgHinhAnh" runat="server" ImageUrl='<%# Eval("HINHANH") %>' Height="300px" Width="296px" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="MOTA" HeaderText="Mô tả" />
                        <asp:BoundField DataField="SOLUONG" HeaderText="Số lượng" />
                        <asp:BoundField DataField="GIA" DataFormatString="{0:N0}" HeaderText="Đơn giá" />
                        <asp:BoundField DataField="MALOAI" HeaderText="Mã loại" />
                        <asp:BoundField DataField="GIOITINH" HeaderText="Giới tính" />
                        <asp:CommandField ShowSelectButton="True"  SelectText="Chọn"/>
                    </Columns>
                </asp:GridView>
            </div>
    </section>
</asp:Content>
