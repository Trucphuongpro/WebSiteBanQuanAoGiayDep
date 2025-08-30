<%@ Page Title="" Language="C#" MasterPageFile="~/Mainpage.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="project1.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="data-cart container">
        <section class="container my-2">
        <div class="d-flex justify-content-center text-center">
                <asp:GridView ID="gv_cart" BorderWidth="2" runat="server" AutoGenerateColumns="False" Height="417px" Width="1109px"
                    GridLines="Both" CellPadding="4" CellSpacing="0" BorderColor="#CCCCCC" BorderStyle="Solid" OnRowCommand="gv_cart_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="TENSP" HeaderText="Tên sản phẩm" />
                        <asp:TemplateField HeaderText="Hình ảnh">
                            <ItemTemplate>
                                <asp:Image ID="imgHinhAnh" runat="server" ImageUrl='<%# Eval("HINHANH") %>' Height="300px" Width="296px" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="MOTA" HeaderText="Mô tả" />
                        
                        <asp:TemplateField HeaderText="Số lượng">
                            <ItemTemplate>
                                <asp:Button ID="btn_tru" runat="server" CssClass="btn btn-primary bg-danger border-danger" CommandArgument='<%# Eval("MASP") %>' CommandName="Tru" Text="-" />
                                <asp:TextBox ID="txt_soluong" Text = '<%# Eval("SOLUONG") %>' Width="50px" runat="server"></asp:TextBox>
                                <asp:Button ID="btn_cong" runat="server" CssClass="btn btn-primary bg-danger border-danger" CommandArgument='<%# Eval("MASP") %>' CommandName="Cong" Text="+" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="GIA" DataFormatString="{0:N0}" HeaderText="Đơn giá" />
                        <asp:BoundField DataField="THANHTIEN" DataFormatString="{0:N0}" HeaderText="Thành tiền" />

                    </Columns>
                </asp:GridView>
            </div>
    </section>
    </div>
</asp:Content>
