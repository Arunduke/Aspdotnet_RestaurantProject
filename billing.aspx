<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="billing.aspx.cs" Inherits="RestorantRestaurant.billing" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8">
    <title>Restoran</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/icons8-1.png" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600&family=Nunito:wght@600;700;800&family=Pacifico&display=swap" rel="stylesheet">

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">
</head>

    <body>
    <form id="form2" runat="server">
        <div class="container-xxl bg-white p-0">
            <!-- Spinner Start -->
            <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
                <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
                    <span class="sr-only">Loading...</span>
                </div>
            </div>
            <!-- Spinner End -->


            <!-- Navbar & Hero Start -->
            <div class="container-xxl position-relative p-0">
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4 px-lg-5 py-3 py-lg-0">
                    <a href="" class="navbar-brand p-0">
                        <h1 class="text-primary m-0"><i class="fa fa-utensils me-3"></i>Restoran</h1>
                        <!-- <img src="img/logo.png" alt="Logo"> -->
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                        <span class="fa fa-bars"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarCollapse">
                        <div class="navbar-nav ms-auto py-0 pe-4">
                            <a href="index.aspx" class="nav-item nav-link">Home</a>
                            <a href="billing.aspx" class="nav-item nav-link active">Billing</a>
                           <%-- <a href="" class="nav-item nav-link">Order</a>--%>
                        </div>
                    </div>
                </nav>

                <div class="container-xxl py-5 bg-dark hero-header mb-5">
                    <div class="container text-center my-5 pt-5 pb-4">
                        <h1 class="display-3 text-white mb-3 animated slideInDown">Billing</h1>
                    </div>
                </div>
            </div>
            <!-- Navbar & Hero End -->


            <!-- Menu Start -->
            <div class="container-xxl py-5">
                <div class="container">
                    <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
                        <h5 class="section-title ff-secondary text-center text-primary fw-normal">Food Menu</h5>
                        <h1 class="mb-5">Most Popular Items</h1>
                    </div>
                    <div class="tab-class text-center wow fadeInUp" data-wow-delay="0.1s">
                        <ul class="nav nav-pills d-inline-flex justify-content-center border-bottom mb-5">
                            <li class="nav-item">
                                <a class="d-flex align-items-center text-start mx-3 ms-0 pb-3 active" data-bs-toggle="pill" href="#tab-1">
                                    <i class="fa fa-coffee fa-2x text-primary"></i>
                                    <div class="ps-3">
                                        <small class="text-body">Popular</small>
                                        <h6 class="mt-n1 mb-0">DRINKS</h6>
                                    </div>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="d-flex align-items-center text-start mx-3 pb-3" data-bs-toggle="pill" href="#tab-2">
                                    <i class="fa fa-hamburger fa-2x text-primary"></i>
                                    <div class="ps-3">
                                        <small class="text-body">Special</small>
                                        <h6 class="mt-n1 mb-0">MAIN COURSE</h6>
                                    </div>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="d-flex align-items-center text-start mx-3 me-0 pb-3" data-bs-toggle="pill" href="#tab-3">
                                    <i class="fa fa-utensils fa-2x text-primary"></i>
                                    <div class="ps-3">
                                        <small class="text-body">Lovely</small>
                                        <h6 class="mt-n1 mb-0">STARTERS</h6>
                                    </div>
                                </a>
                            </li>
                        </ul>
                        <!---------Drinks---->
                        <div class="tab-content">
                            <div id="tab-1" class="tab-pane fade show p-0 active">
                                <div class="row g-4">

                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/milk-1.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>BlueBerry Mojito</span>
                                                    <span class="text-primary">$ 100</span>
                                                    <asp:Button ID="btn_Add1" runat="server" Text="+" OnClick="btn_Add1_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/milk-2.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Lime Soda</span>
                                                    <span class="text-primary">$ 80</span>
                                                    <asp:Button ID="btn_Add2" runat="server" Text="+" OnClick="btn_Add2_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/milk-3.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Lime Mint</span>
                                                    <span class="text-primary">$ 50</span>
                                                    <asp:Button ID="btn_Add3" runat="server" Text="+" OnClick="btn_Add3_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/milk-k.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Ice Cream</span>
                                                    <span class="text-primary">$ 90</span>
                                                    <asp:Button ID="btn_Add4" runat="server" Text="+" OnClick="btn_Add4_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-1.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Vennila Shake</span>
                                                    <span class="text-primary">$ 120</span>
                                                    <asp:Button ID="btn_Add5" runat="server" Text="+" OnClick="btn_Add5_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-3.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Oreo Shake</span>
                                                    <span class="text-primary">$ 130</span>
                                                    <asp:Button ID="btn_Add6" runat="server" Text="+" OnClick="btn_Add6_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!--------Main Course----------->
                            <div id="tab-2" class="tab-pane fade show p-0">
                                <div class="row g-4">
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/main-2.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Chicken Biryani</span>
                                                    <span class="text-primary">$ 250</span>
                                                    <asp:Button ID="btn_Add7" runat="server" Text="+" OnClick="btn_Add7_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/main-4.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Mutton Biryani</span>
                                                    <span class="text-primary">$ 350</span>
                                                    <asp:Button ID="btn_Add8" runat="server" Text="+" OnClick="btn_Add8_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/main-5.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Egg Biryani</span>
                                                    <span class="text-primary">$ 170</span>
                                                    <asp:Button ID="btn_Add9" runat="server" Text="+" OnClick="btn_Add9_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/main-6.jpeg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Fish Biryani</span>
                                                    <span class="text-primary">$ 200</span>
                                                    <asp:Button ID="btn_Add10" runat="server" Text="+" OnClick="btn_Add10_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-9.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>MUTTON PEPPER TAWA FRY</span>
                                                    <span class="text-primary">$ 250</span>
                                                    <asp:Button ID="btn_Add11" runat="server" Text="+" OnClick="btn_Add11_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-8.jpg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>CHICKEN MANCHURIAN</span>
                                                    <span class="text-primary">$ 200</span>
                                                    <asp:Button ID="btn_Add12" runat="server" Text="+" OnClick="btn_Add12_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!--------Starters---------->

                            <div id="tab-3" class="tab-pane fade show p-0">
                                <div class="row g-4">
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/menu-5.jp" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>AH SPECIAL TAWA PLATTER</span>
                                                    <span class="text-primary">$ 1100</span>
                                                    <asp:Button ID="btn_Add13" runat="server" Text="+" OnClick="btn_Add13_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/menu-6.g" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Rosted Fish</span>
                                                    <span class="text-primary">$ 360</span>
                                                    <asp:Button ID="btn_Add14" runat="server" Text="+" OnClick="btn_Add14_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/menu-7.jp" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Chicken Fizza</span>
                                                    <span class="text-primary">$ 280</span>
                                                    <asp:Button ID="btn_Add15" runat="server" Text="+" OnClick="btn_Add15_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/menu-8.jp" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Grill Chicken</span>
                                                    <span class="text-primary">$ 450</span>
                                                    <asp:Button ID="btn_Add16" runat="server" Text="+" OnClick="btn_Add16_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-4.jp" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Shawarma</span>
                                                    <span class="text-primary">$ 110</span>
                                                    <asp:Button ID="btn_Add17" runat="server" Text="+" OnClick="btn_Add17_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-lg-6">
                                        <div class="d-flex align-items-center">
                                            <img class="flex-shrink-0 img-fluid rounded" src="img/men-5.jg" alt="" style="width: 80px;">
                                            <div class="w-100 d-flex flex-column text-start ps-4">
                                                <h5 class="d-flex justify-content-between border-bottom pb-2">
                                                    <span>Chicken Burger</span>
                                                    <span class="text-primary">$ 150</span>
                                                    <asp:Button ID="btn_Add18" runat="server" Text="+" OnClick="btn_Add18_Click" />
                                                </h5>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Menu End -->



            <!------Ordering Starting----->

            <div class="container col-10 p-5 shadow-sm">
                <h3 style="text-align: center; color: orange;" class="text-decoration-underline">ORDER HERE</h3>
                <br />
                <div class="row mb-3">
                    <div class="col">
                        <asp:Label runat="server" Text="CustomerName" CssClass="form-text text-dark"></asp:Label>
                        <asp:TextBox ID="txt_cus_Name" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col">
                        <asp:Label runat="server" Text="GrandTotal" CssClass="form-text text-dark"></asp:Label>
                        <asp:TextBox ID="txt_grnd_Total" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                    <div class="col">
                        <asp:Label runat="server" Text="PaymentType" CssClass="form-text text-dark"></asp:Label>
                        <asp:DropDownList ID="ddl_Payment" runat="server" CssClass="form-control">
                            <asp:ListItem></asp:ListItem>
                            <asp:ListItem>Cash On Delivery</asp:ListItem>
                            <asp:ListItem>Online</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <hr class="border-5 " />
                <div class="row mb-3">
                    <div class="col">
                        <asp:Label runat="server" Text="ItemName" CssClass="form-text text-dark"></asp:Label>
                        <asp:TextBox ID="txt_itm_Name" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col">
                        <asp:Label runat="server" Text="ItemPrice" CssClass="form-text text-dark"></asp:Label>
                        <asp:TextBox ID="txt_itm_Price" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalCulate"></asp:TextBox>
                    </div>
                    <div class="col">
                        <asp:Label runat="server" Text="Quantity" CssClass="form-text text-dark"></asp:Label><br />
                        <asp:DropDownList ID="ddl_itm_Qty" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalCulate">
                            <asp:ListItem></asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="row mb-3">
                    <div class="col-3">
                        <asp:Label runat="server" Text="Total" CssClass="form-text text-dark"></asp:Label>
                        <asp:TextBox ID="txt_Total" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>
                    <div class="col-3">
                        <asp:Label runat="server" Text="Discount" CssClass="form-text text-dark"></asp:Label>
                        <asp:DropDownList ID="ddl_Discount" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalCulate">
                            <asp:ListItem></asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>30</asp:ListItem>
                            <asp:ListItem>40</asp:ListItem>
                            <asp:ListItem>50</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-3">
                        <asp:Label runat="server" Text="Gst" CssClass="form-text text-dark"></asp:Label>
                        <asp:DropDownList ID="ddl_Gst" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="CalCulate">
                            <asp:ListItem></asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>13</asp:ListItem>
                            <asp:ListItem>18</asp:ListItem>
                            <asp:ListItem>20</asp:ListItem>
                            <asp:ListItem>25</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <%--<div class="row mb-3">
                </div>
                <div class="row mb-3">
                </div>--%>
                <br />
                <div class="row mb-3">
                    <div class="col">
                        <asp:Button ID="btn_Billing" runat="server" Text="Save to List" CssClass="rounded-3 border-light text-white" BackColor="Blue" OnClick="btn_Billing_Click" />
                    </div>
                    <div class="col">
                    </div>
                </div>
                <br />
                <hr class="border-5" />
                <!------Grid Start---->
                <div class="container col-10 p-5 table-hover">
                    <asp:GridView ID="gv_Menu" runat="server" Visible="true" HeaderStyle-BorderStyle="Double" CssClass="table-bordered border-light p-4 align-items-lg-center" AutoGenerateColumns="false" OnRowCommand="gv_Menu_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="item" HeaderText="ItemName" />
                            <asp:BoundField DataField="price" HeaderText="Price" />
                            <asp:BoundField DataField="qty" HeaderText="Quantity" />
                            <asp:BoundField DataField="dis" HeaderText="Discount (%)" />
                            <asp:BoundField DataField="gst" HeaderText="Gst (%)" />
                            <asp:BoundField DataField="total" HeaderText="Total" />
                            <asp:ButtonField ButtonType="Link" HeaderText="Action" Text="Remove Item" ControlStyle-CssClass="text-danger text-decoration-underline" CommandName="Remove" />
                        </Columns>
                    </asp:GridView>
                </div>
                <div class="col">
                    <asp:Button ID="btn_finalSumbit" runat="server" Text="Final Bill" CssClass="rounded-3 border-light text-white" BackColor="#00cc00" OnClick="btn_finalSumbit_Click" />
                </div>
            </div>

            <!------Grid End---->
            <!------Ordering End---->


            <!-- Footer Start -->
            <div class="container-fluid bg-dark text-light footer pt-5 mt-5 wow fadeIn" data-wow-delay="0.1s">
                <div class="container py-5">
                    <div class="row g-5">
                        <div class="col-lg-3 col-md-6">
                            <h4 class="section-title ff-secondary text-start text-primary fw-normal mb-4">Company</h4>
                            <a class="btn btn-link" href="">About Us</a>
                            <a class="btn btn-link" href="">Contact Us</a>
                            <a class="btn btn-link" href="">Reservation</a>
                            <a class="btn btn-link" href="">Privacy Policy</a>
                            <a class="btn btn-link" href="">Terms & Condition</a>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <h4 class="section-title ff-secondary text-start text-primary fw-normal mb-4">Contact</h4>
                            <p class="mb-2"><i class="fa fa-map-marker-alt me-3"></i>123 Street, New York, USA</p>
                            <p class="mb-2"><i class="fa fa-phone-alt me-3"></i>+012 345 67890</p>
                            <p class="mb-2"><i class="fa fa-envelope me-3"></i>info@example.com</p>
                            <div class="d-flex pt-2">
                                <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-twitter"></i></a>
                                <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-facebook-f"></i></a>
                                <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-youtube"></i></a>
                                <a class="btn btn-outline-light btn-social" href=""><i class="fab fa-linkedin-in"></i></a>
                            </div>
                        </div>
                        <div class="col-lg-3 col-md-6">
                            <h4 class="section-title ff-secondary text-start text-primary fw-normal mb-4">Opening</h4>
                            <h5 class="text-light fw-normal">Monday - Saturday</h5>
                            <p>09AM - 09PM</p>
                            <h5 class="text-light fw-normal">Sunday</h5>
                            <p>10AM - 08PM</p>
                        </div>
                    </div>
                </div>
            </div>
            <!-- Footer End -->


            <!-- Back to Top -->
            <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>
        </div>

        <!-- JavaScript Libraries -->
        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="lib/wow/wow.min.js"></script>
        <script src="lib/easing/easing.min.js"></script>
        <script src="lib/waypoints/waypoints.min.js"></script>
        <script src="lib/counterup/counterup.min.js"></script>
        <script src="lib/owlcarousel/owl.carousel.min.js"></script>
        <script src="lib/tempusdominus/js/moment.min.js"></script>
        <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
        <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

        <!-- Template Javascript -->
        <script src="js/main.js"></script>
    </form>
</body>

</html>
