<%@ Page Title="" Language="C#" MasterPageFile="~/Mainpage.Master" AutoEventWireup="true" CodeBehind="Mainpage.aspx.cs" Inherits="project1.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" href="Content/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" 
    integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" 
    crossorigin="anonymous" referrerpolicy="no-referrer" />
    <section class="myContainer my-3">
        <div class="container">
            <div class="slider py-1">
                <div id="carouselExampleIndicators" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-indicators">
                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
                    </div>
                    <%--hinh anh hien thi banner--%>
                    <div class="carousel-inner">
                      <div class="carousel-item active">
                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/slider_1.jpg?1705909623213" class="d-block w-100" alt="...">
                      </div>
                      <div class="carousel-item">
                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/slider_1.jpg?1705909623213" class="d-block w-100" alt="...">
                      </div>
                      <div class="carousel-item">
                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/slider_1.jpg?1705909623213" class="d-block w-100" alt="...">
                      </div>

                    </div>
                    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                      <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                      <span class="visually-hidden">Previous</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                      <span class="carousel-control-next-icon" aria-hidden="true"></span>
                      <span class="visually-hidden">Next</span>
                    </button>
                  </div>
            </div>

            <div class="product-list mb-3 pt-2">
                <div class="product-title border-bottom  text-light ">
                    <div class="row py-0 ">
                        <div class="col-md-4">
                            <strong class="bg-danger">Thời trang</strong>
                        </div>
                        <div class="col-md-8 text-end text-danger">
                            
                            <div class="row text-danger">
                                <div class="col">Thời trang nữ</div>
                                <div class="col">Thời trang nam</div>
                                <div class="col">Trang sức</div>
                                <div class="col">Giày dép nữ</div>
                                <div class="col">Giày dép nam</div>
                            </div>

                        </div>
                    </div>
                </div>
                <div class="row py-2">
                    <div class="col-md-5">
                        <div class="row">
                            
                            <div class="col-md-12">
                                <div id="carouselExampleIndicators1" class="carousel slide" data-bs-ride="carousel">
                                    <div class="carousel-indicators">
                                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
                                      <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
                                    </div>
                                    <div class="carousel-inner">
                                      <div class="carousel-item active">
                                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/banner_fashion_1.jpg?1705909623213" class="d-block w-100" alt="...">
                                      </div>
                                      <div class="carousel-item">
                                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/banner_fashion_1.jpg?1705909623213" class="d-block w-100" alt="...">
                                      </div>
                                      <div class="carousel-item">
                                        <img src="https://bizweb.dktcdn.net/100/429/689/themes/869367/assets/banner_fashion_1.jpg?1705909623213" class="d-block w-100" alt="...">
                                      </div>
                                    </div>
                                    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators1" data-bs-slide="prev">
                                      <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                      <span class="visually-hidden">Previous</span>
                                    </button>
                                    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators1" data-bs-slide="next">
                                      <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                      <span class="visually-hidden">Next</span>
                                    </button>
                                  </div>
                            </div>
                            <div class="col-md-1">

                            </div>
                        </div>
                    </div>
                    <div class="col-md-7">
                        <div class="row">
                            <div class="col"  style="width: 200px;">
                                <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                                <div class="border-1 border-dark text-center">
                                    <h4>Giày thể thao</h4>
                                    <h3>1.000.000 đ</h3>
                                </div>
                            </div>
                            <div class="col"  style="width: 200px;">
                                <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                                <div class="border-1 border-dark text-center">
                                    <h4>Giày thể thao</h4>
                                    <h3>1.000.000 đ</h3>
                                </div>
                            </div>
                            <div class="col"  style="width: 200px;">
                                <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                                <div class="border-1 border-dark text-center">
                                    <h4>Giày thể thao</h4>
                                    <h3>1.000.000 đ</h3>
                                </div>
                            </div>
                            
                        </div>
                    </div>
                </div>
                <div class="row">

                    <div class="col ">
                        <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                        <div class="border-1 border-dark text-center">
                            <h4>Giày thể thao</h4>
                            <h3>1.000.000 đ</h3>
                        </div>
                    </div>
                    <div class="col">
                        <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                        <div class="border-1 border-dark text-center">
                            <h4>Giày thể thao</h4>
                            <h3>1.000.000 đ</h3>
                        </div>
                    </div>
                    <div class="col">
                        <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                        <div class="border-1 border-dark text-center">
                            <h4>Giày thể thao</h4>
                            <h3>1.000.000 đ</h3>
                        </div>
                    </div>
                    <div class="col">
                        <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                        <div class="border-1 border-dark text-center">
                            <h4>Giày thể thao</h4>
                            <h3>1.000.000 đ</h3>
                        </div>
                    </div>
                    <div class="col">
                        <img src="https://bizweb.dktcdn.net/thumb/medium/100/429/689/products/304itd0-a0u-vuong-a0954654-0a43-4a9c-a026-5786147d0bf0.jpg?v=1623808988217" class="img-fluid" alt="">
                        <div class="border-1 border-dark text-center">
                            <h4>Giày thể thao</h4>
                            <h3>1.000.000 đ</h3>
                        </div>
                    </div>
                        
                    
                </div>
            </div>
        </div>
    </section>
    
</asp:Content>
