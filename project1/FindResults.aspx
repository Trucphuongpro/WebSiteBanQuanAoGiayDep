<%@ Page Title="" Language="C#" MasterPageFile="~/Mainpage.Master" AutoEventWireup="true" CodeBehind="FindResults.aspx.cs" Inherits="project1.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-3">
        <div class="row">
            <h3 class="text-center">
                <asp:Label ID="txt_find_title" runat="server" Text=""></asp:Label>
            </h3>
        </div>
        <div class="row justify-content-center border-top text-light">
            <div class="col-12 d-flex justify-content-center">
                <asp:DataList ID="DataListFindResult" runat="server" RepeatColumns="4" CssClass="mx-auto">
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

        </div>
    </div>
</asp:Content>
