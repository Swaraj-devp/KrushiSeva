<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />
<link href="<c:url value="/resources/assets/css/all.min.css"/>" rel="stylesheet">
<link href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>" rel="stylesheet">

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-5 mx-2">
        <div class="row">
            <div class="col-xl-12 m-25">
                <div class="card custom-card shadow-sm" style="padding:10px">
                    <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Supplier List</h5>
                        <a href="/suppliers/addSupplierForm" class="btn btn-primary btn-sm">Add Supplier</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="supplierTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Supplier Name</th>
                                        <th>Contact</th>
                                        <th>Email</th>
                                        <th>GST No</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="supplier" items="${supplierList}">
                                        <tr>
                                            <td><a href="/suppliers/details?id=${supplier.id}">${supplier.name}</a></td>
                                            <td>${supplier.mobileNo}</td>
                                            <td>${supplier.email}</td>
                                            <td>${supplier.gstNo}</td>
                                            <td>
                                                <a href="/suppliers/select-supplier?id=${supplier.id}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                &nbsp; &nbsp;
                                                <%-- <a href="/suppliers/delete-supplier?id=${supplier.id}" onclick="return confirm('Are you sure you want to delete this supplier?');">
                                                    <i class="ri-delete-bin-line side-menu__icon"></i>
                                                </a> --%>
                                            </td>
                                        </tr>
                                    </c:forEach>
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

<!-- DataTables Initialization -->
<script src="<c:url value="/resources/assets/jquery-3.7.0.min.js"/>"></script>
<script src="<c:url value="/resources/assets/jquery.dataTables.min.js"/>"></script>
<script>
    $(document).ready(function() {
        // Initialize DataTable
        var table = $('#supplierTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 7
        });

        // Custom search box styling
        $('#supplierTable_filter input').addClass('form-control');
        $('#supplierTable_filter input').attr('placeholder', 'Search suppliers...');
    });
</script>
