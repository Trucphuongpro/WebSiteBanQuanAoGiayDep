<%@ Page Title="" Language="C#" MasterPageFile="~/Mainpage.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="project1.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mb-3">
        <div class="product-details d-flex justify-content-center mt-5">
            <div class="row">
                <div class="col-md-6">
                    <asp:Image ID="imgProduct"  runat="server" Width="300px" Height="300px" CssClass="img-thumbnail" />
                </div>
                <div class="col-md-6">
                    <h2><asp:Label ID="lblProductName" runat="server" Text=""></asp:Label></h2>
                    <p><strong>Đơn giá:</strong> <asp:Label ID="lblPrice" runat="server" Text=""></asp:Label></p>
                    <p><strong>Mô tả:</strong></p>
                    <p><asp:Label ID="lblDescription" runat="server" Text=""></asp:Label></p>
                    <p><strong>Số lượng:</strong> <asp:Label ID="lblQuantity" runat="server" Text=""></asp:Label></p>
                    <asp:Button ID="btnAddToCart" runat="server" Text="Thêm vào giỏ hàng" CssClass="btn btn-primary" OnClick="btnAddToCart_Click" />
                </div>
            </div>
            

        </div>
        <div class="hint-products">
            <div class="row">
                <h4 class="mt-3 bg-danger text-light" style="width: auto;">Các sản phẩm tương tự</h4>
                <div class="hint-product   d-flex justify-content-center border-top border-bottom text-light">
                    <asp:DataList ID="DataListProduct" runat="server" RepeatColumns="5">
                        <ItemTemplate>
                            <div class="card ms-3 my-3" style="width: 14rem;">
                                <asp:Image ID="imgProduct" class="card-img-top img-fluid" Height="200px" Width="100%" runat="server" ImageUrl='<%# Eval("HINHANH") %>' />
                                <div class="card-body">
                                    <h5 class="card-title">
                                        <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("TENSP").ToString() %>'></asp:Label>

                                    </h5>
                                    <p class="card-text">

                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("GIA") + " VND"%>'></asp:Label>
                                    </p>
                                    <asp:HyperLink ID="link_to_product" class="btn btn-primary" NavigateUrl='<%# "ProductDetails.aspx?MASP=" + Eval("MASP") %>' runat="server">Chi tiết</asp:HyperLink>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                </div>

                <div class="col text-center">
                    <asp:HyperLink ID="link_more_products" class="btn btn-primary bg-danger border-danger"  runat="server">Xem thêm</asp:HyperLink>
                </div>
            </div>
        </div>
        
    </div>
    
</asp:Content>
