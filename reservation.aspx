<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reservation.aspx.cs" Inherits="RestorantRestaurant.reservation" %>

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
    <form id="form1" runat="server">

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
                        <div class="nav-item dropdown">
                            <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Pages</a>
                            <div class="dropdown-menu m-0">
                                <a href="about.aspx" class="dropdown-item">About</a>
                                <a href="services.aspx" class="dropdown-item">Service</a>
                                <a href="reservation.aspx" class="dropdown-item active">TableReservation</a>
                                <a href="viewbooking.aspx" class="dropdown-item">View Booking</a>
                            </div>
                        </div>
                        <a href="menu.aspx" class="nav-item nav-link">Menu</a>
                        <a href="contact.aspx" class="nav-item nav-link">Contact</a>
                        <a href="login.aspx" class="nav-item nav-link">Admin</a>
                        <a href="login.aspx" class="nav-item nav-link">Logout</a>
                    </div>
                </div>
            </nav>

            <div class="container-xxl py-5 bg-dark hero-header mb-5">
                <div class="container text-center my-5 pt-5 pb-4">
                    <h1 class="display-3 text-white mb-3 animated slideInDown">Table Reservation</h1>
                    <nav aria-label="breadcrumb">
                        <ol class="breadcrumb justify-content-center text-uppercase">
                            <li class="breadcrumb-item"><a href="#">Home</a></li>
                            <li class="breadcrumb-item"><a href="#">Pages</a></li>
                            <li class="breadcrumb-item text-white active" aria-current="page">Table Reservation</li>
                        </ol>
                    </nav>
                </div>
            </div>
        </div>


        <!-- Reservation Start -->
        <div class="text-center wow fadeInUp" data-wow-delay="0.1s">
            <h1 class="section-title ff-secondary text-center text-primary fw-normal">Reservation</h1>
        </div>
        <div class="container-xxl py-5 px-0 wow fadeInUp" data-wow-delay="0.1s">
            <div class="row g-0">
                <div class="col-md-6">
                    <div class="video">
                        <button type="button" class="btn-play" data-bs-toggle="modal" data-src="https://www.youtube.com/embed/DWRcNpR6Kdc" data-bs-target="#videoModal">
                            <span></span>
                        </button>
                    </div>
                </div>
                <div class="col-md-6 bg-dark d-flex align-items-center">
                    <div class="p-5 wow fadeInUp" data-wow-delay="0.2s">
                        <h5 class="section-title ff-secondary text-start text-primary fw-normal">Reservation</h5>
                        <h1 class="text-white mb-4">Book A Table Online</h1>
                        <form>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label2" runat="server" Text="Name" CssClass="text-white"></asp:Label>
                                        <asp:TextBox ID="txt_book_Name" runat="server" type="text" class="form-control" placeholder="Your Name"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label1" runat="server" Text="E-Mail" CssClass="text-white"></asp:Label>
                                        <asp:TextBox ID="txt_book_Email" runat="server" type="email" class="form-control" placeholder="Your Name"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating date" id="date3" data-target-input="nearest">
                                        <asp:Label ID="lbl_Date" runat="server" Text="Date" CssClass="text-white"></asp:Label>
                                        <asp:TextBox ID="txt_book_Date" runat="server" type="date" class="form-control" placeholder="Date & Time"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label6" runat="server" Text="Time" CssClass="text-white"></asp:Label>
                                        <asp:TextBox ID="txt_book_Time" runat="server" type="time" class="form-control" placeholder="Date & Time"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label7" runat="server" Text="Phone Number" CssClass="text-white"></asp:Label>
                                        <asp:TextBox ID="txt_book_PNumber" runat="server" type="text" class="form-control" placeholder="Date & Time"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label3" runat="server" Text="No. of Person" CssClass="text-white"></asp:Label>
                                        <asp:DropDownList ID="ddl_book_Person" runat="server" class="form-select" placeholder="No. of Person">
                                            <asp:ListItem Value=""></asp:ListItem>
                                            <asp:ListItem Value="1"></asp:ListItem>
                                            <asp:ListItem Value="2"></asp:ListItem>
                                            <asp:ListItem Value="3"></asp:ListItem>
                                            <asp:ListItem Value="4"></asp:ListItem>
                                            <asp:ListItem Value="5"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label4" runat="server" Text="Preferred Food" CssClass="text-white"></asp:Label>
                                        <asp:DropDownList ID="ddl_book_Country" runat="server" class="form-select" placeholder="No. of Person">
                                            <asp:ListItem Value=""></asp:ListItem>
                                            <asp:ListItem Value="Indian"></asp:ListItem>
                                            <asp:ListItem Value="Continental"></asp:ListItem>
                                            <asp:ListItem Value="Mexican"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <asp:Label ID="Label5" runat="server" Text="Occasion" CssClass="text-white"></asp:Label>
                                        <asp:DropDownList ID="ddl_book_Occation" runat="server" class="form-select" placeholder="No. of Person">
                                            <asp:ListItem Value=""></asp:ListItem>
                                            <asp:ListItem Value="Brithday"></asp:ListItem>
                                            <asp:ListItem Value="Wedding"></asp:ListItem>
                                            <asp:ListItem Value="Anniversary"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <asp:Button ID="btn_Reservation" runat="server" class="btn btn-primary w-100 py-3" type="submit" Text="Book Now" OnClick="btn_Reservation_Click" />
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="videoModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content rounded-0">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Youtube Video</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <!-- 16:9 aspect ratio -->
                        <div class="ratio ratio-16x9">
                            <iframe class="embed-responsive-item" src="" id="video" allowfullscreen allowscriptaccess="always"
                                allow="autoplay"></iframe>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Reservation Start -->


    </form>
</body>
</html>
