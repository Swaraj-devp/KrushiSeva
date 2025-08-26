<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<div class="main-content app-content">
    <div class="my-2 mx-4">
        <div class="row" >
            <div class="col-xl-12 ">
                <div class="card custom-card shadow-sm">
                    <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Products</h5>
                        <a href="/addProductForm" class="btn btn-primary btn-sm">Add Product</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="productsTable" class="table table-bordered table-striped mb-0" style="padding:10px; postion:fixed">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Product Name</th>
                                        <th>Manufacture</th>
                                        <th>Item Type</th>
                                        <th>Packing</th>
                                        <th>Storage</th>
                                        <th>Current Stock</th>
                                        <th>Expiry Date</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${itemList}">
                                        <tr>
                                            <td><a href="details?id=${item.id}" class="details">${item.productName}</a></td>
                                            <td>${item.manuFacture.shortName}</td>
                                            <td>${item.itemType}</td>
                                            <td>${item.packing}</td>
                                            <td>${item.godown}</td>
                                            <td>${item.openingStock}</td>
                                            <td>${item.expiryDate}</td>
                                            <td>
                                                <a href="/products/select-for-add-stock?id=${item.id}">
                                                    <i class="ri-add-line side-menu__icon"></i> 
                                                </a>
                                                <a href="/products/select?id=${item.id}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                <a href="#" onclick="deleteProduct(${item.id})">
                                                    <i class="ri-delete-bin-line side-menu__icon"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty itemList}">
                                        <tr>
                                            <td colspan="8" class="text-center">No products found.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
    function deleteProduct(id) {
        if (confirm('Are you sure you want to delete this item?')) {
            $.ajax({
                url: `/products/delete?id=${id}`,
                method: 'DELETE',
                success: function() {
                    alert('Product deleted successfully');
                    // Refresh the DataTable to reflect the changes
                    $('#productsTable').DataTable().row($('#productsTable').find(`[data-id="${id}"]`)).remove().draw();
                },
                error: function() {
                    alert('Error deleting product');
                }
            });
        }
    }

    $(document).ready(function() {
        // Initialize DataTable
        var table = $('#productsTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 7,
            // Add responsive support
            "responsive": true,
        });

        // Custom search box styling
        $('#productsTable_filter input').addClass('form-control').attr('placeholder', 'Search products...');
    });
</script>
