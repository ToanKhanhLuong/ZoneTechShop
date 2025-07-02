<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Xây dựng Cấu Hình</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <!-- Bootstrap -->
    <link rel="stylesheet" href="css/bootstrap.min.css"/>

    <!-- Other Styles -->
    <link rel="stylesheet" href="css/font-awesome.min.css"/>
    <link rel="stylesheet" href="css/style.css"/>
</head>
<body>
<!-- HEADER -->
<jsp:include page="HomePage/Header.jsp"/>
<!-- /HEADER -->

<div class="container mt-4">
    <h3 class="text-primary mb-4">Xây Dựng Cấu Hình PC</h3>
    <form id="buildForm">
        <div class="row">
            <c:set var="index" value="0" />
            <c:forEach var="component" items="${componentList}">
                <div class="col-md-6 mb-3">
                    <label class="form-label"><strong><c:out value="${index = index + 1}. ${component.name}"/></strong></label>
                    <div class="input-group">
                        <input type="text" class="form-control" id="selected-${component.type}" readonly placeholder="Chưa chọn"/>
                        <button type="button" class="btn btn-outline-primary" data-toggle="modal" data-target="#selectModal" data-type="${component.type}">Chọn ${component.name}</button>
                    </div>
                </div>
            </c:forEach>
        </div>
    </form>
    <div class="text-end mt-4">
        <button class="btn btn-success">Lưu cấu hình</button>
        <button class="btn btn-outline-secondary">Tải Excel</button>
        <button class="btn btn-outline-info">Tải ảnh cấu hình</button>
        <button class="btn btn-primary">Xem & In</button>
    </div>
</div>

<!-- Modal chọn linh kiện -->
<div class="modal fade" id="selectModal" tabindex="-1" aria-labelledby="selectModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="selectModalLabel">Chọn linh kiện</h5>
                <button type="button" class="btn-close" data-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-3">
                        <h6>Bộ lọc</h6>
                        <form id="filterForm">
                            <div class="form-group">
                                <label>Hãng</label>
                                <c:forEach var="brand" items="${brandList}">
                                    <div><input type="checkbox" name="brand" value="${brand.name}" /> ${brand.name}</div>
                                </c:forEach>
                            </div>
                        </form>
                    </div>
                    <div class="col-md-9">
                        <input type="text" id="searchInput" class="form-control mb-3" placeholder="Tìm linh kiện..."/>
                        <div id="productList" class="row">
                            <!-- Dữ liệu AJAX render tại đây -->
                        </div>
                        <div class="d-flex justify-content-center mt-3">
                            <ul class="pagination">
                                <li class="page-item"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<!-- FOOTER -->
<jsp:include page="HomePage/Footer.jsp"/>
<!-- /FOOTER -->

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
<script>
    $('#selectModal').on('show.bs.modal', function (event) {
        const button = $(event.relatedTarget);
        const type = button.data('type');
        $('#selectModalLabel').text('Chọn linh kiện: ' + type);
        loadProducts(type);
    });

    function loadProducts(type) {
        $.get('ProductByTypeServlet', {type: type}, function (data) {
            $('#productList').html(data);
        });
    }
</script>
</body>
</html>