<%@ Page Title="" Language="C#" MasterPageFile="~/Mainpage.Master" AutoEventWireup="true" CodeBehind="SpTheoLoai.aspx.cs" Inherits="project1.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="myContainer my-3">
        <div class="container">
            <div class="introduction">
                <div class="row">
                    <div class="col">
                        <div class="row d-flex justify-content-center">
                            <asp:Label ID="Label1" class="fs-1 text-center" runat="server" Text=""></asp:Label>
                        </div>
                        <div class="row d-flex justify-content-center">
                            <asp:Image ID="Image1" Width="80%" Height="80%" runat="server" ImageUrl="https://bizweb.dktcdn.net/100/429/689/files/banner-trang-chu5-dbebb977bc.jpg?v=1623553651937" />
                        </div>
                    </div>
                </div>
            </div>
            <div class="listSP container my-3 d-flex justify-content-center">
                <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" OnItemDataBound="DataList1_ItemDataBound">
                    <ItemTemplate>
                        <div class="card ms-3 my-3" style="width: 14rem;">
                            <asp:Image ID="Image1"  class="card-img-top img-fluid" Height="200px" Width="100%"    runat="server" ImageUrl='<%# Eval("HINHANH") %>' />             
                            <div class="card-body">
                                <h5 class="card-title">
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("TENSP").ToString() %>'></asp:Label>

                                </h5>
                                <p class="card-text">
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("GIA").ToString() + " VND"%>'></asp:Label>
                                </p>                       
                                <asp:HyperLink ID="hpl_chitiet" class="btn btn-primary"  runat="server">Chi tiết</asp:HyperLink>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>

            </div>
        </div>
    </section>
</asp:Content>
