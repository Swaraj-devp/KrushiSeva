<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Include Bootstrap CSS from local resources -->
<link href="<c:url value='/resources/assets/css/bootstrap.min.css'/>" rel="stylesheet">

<!-- Custom styles -->
<style>
body {
    background-color: rgba(242, 246, 249, 1) !important;
    font-size: .813rem !important;
}
.main-content {
    width: 50%;
    margin-left: auto;
    margin-right: auto;
    padding-top: 20px;
}
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-2">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header justify-content-between">
                        <div class="card-title">Return Product</div>
                    </div>
                    <div class="card-body">
                        <form action="/customer/returnSupplier" method="post" id="productForm">
                            <div class="row">
                                <!-- Product Name Dropdown -->
                                <div class="col-xl-4 col-lg-4 col-md-6 col-sm-12">
                                    <div class="mb-3">
                                        <label for="product" class="form-label">Product Name</label>
                                        <span style="color: red;">*</span>
                                        <div class="input-group">
                                            <select class="form-select form-select-sm" id="productName" name="productId" required>
                                                <option value="">Select Product</option>
                                                <c:forEach var="list" items="${productlist}">
                                                    <option value="${list.id}">${list.productName} ${list.packing}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                    </div>
                                </div>

                                <!-- Quantity Input -->
                                <div class="col-xl-4 col-lg-4 col-md-6 col-sm-12">
                                    <div class="mb-3">
                                        <label for="quantity" class="form-label">Quantity</label>
                                        <span style="color: red;">*</span>
                                        <input type="number" class="form-control form-control-sm" id="quantity" name="quantity" min="1" placeholder="Enter quantity" required>
                                    </div>
                                </div>

                                <!-- Submit and Cancel Buttons -->
                                <div class="col-auto d-flex align-items-end">
                                    <div class="mb-3">
                                        <button class="btn btn-primary btn-sm me-2" type="submit">Return</button>
                                        <a href="/home" class="btn btn-danger btn-sm">Cancel</a>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />
