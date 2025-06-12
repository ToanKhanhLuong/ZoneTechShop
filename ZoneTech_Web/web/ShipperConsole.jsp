<%-- 
    Document   : ShipperConsole
    Created on : Jun 1, 2025, 10:15:35 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Shipper Console</title>
        <!-- Google Fonts -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>

        <!-- Other Styles -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>

    </head>
    <body>
        <!-- HEADER -->
        <jsp:include page="HomePage/Header.jsp"/>
        <!-- /HEADER -->

        <!--        Shipper Console Card-->
        <!-- Shipper Console -->
        <div class="container mt-5 mb-5">
            <h2 class="text-center mb-4 text-primary fw-bold">Shipper Console</h2>
            <div class="table-responsive">
                <table class="table table-bordered table-striped align-middle text-center shadow-sm">
                    <thead class="table-dark">
                        <tr>
                            <th>#</th>
                            <th>Order ID</th>
                            <th>Shipper ID</th>
                            <th>Shipping Date</th>
                            <th>Estimated Delivery</th>
                            <th>Tracking Number</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Dummy Row 1 -->
                        <tr>
                            <td>1</td>
                            <td>OD1001</td>
                            <td>SHIP001</td>
                            <td>2025-06-12</td>
                            <td>2025-06-14</td>
                            <td>VN123456789</td>
                            <td><span class="badge bg-warning text-dark">Pending</span></td>
                            <td>
                                <button class="btn btn-sm btn-success">Nhận đơn</button>
                                <button class="btn btn-sm btn-danger">Huỷ</button>
                            </td>
                        </tr>
                        <!-- Dummy Row 2 -->
                        <tr>
                            <td>2</td>
                            <td>OD1002</td>
                            <td>SHIP001</td>
                            <td>2025-06-10</td>
                            <td>2025-06-13</td>
                            <td>VN987654321</td>
                            <td><span class="badge bg-primary">Shipping</span></td>
                            <td>
                                <button class="btn btn-sm btn-secondary">Xem</button>
                                <button class="btn btn-sm btn-success">Hoàn tất</button>
                            </td>
                        </tr>
                        <!-- Dummy Row 3 -->
                        <tr>
                            <td>3</td>
                            <td>OD1003</td>
                            <td>SHIP001</td>
                            <td>2025-06-09</td>
                            <td>2025-06-11</td>
                            <td>VN111222333</td>
                            <td><span class="badge bg-danger">Cancelled</span></td>
                            <td>
                                <button class="btn btn-sm btn-outline-secondary" disabled>Đã huỷ</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>




        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->
    </body>
</html>
