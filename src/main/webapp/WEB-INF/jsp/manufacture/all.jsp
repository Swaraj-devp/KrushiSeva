<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-5 mx-2">
        <div class="row">
            <div class="col-xl-12 m-25">
                <div class="card custom-card shadow-sm" style="padding:10px;">
                    <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Manufacturers</h5>
                        <a href="manufacture/form/" class="btn btn-primary btn-sm">Add Manufacturer</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="manufacturerTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>MFR No</th>
                                        <th>Short Name</th>
                                        <th>Address</th>
                                        <th>City</th>
                                        <th>PinCode</th>
                                        <th>Mobile No</th>
                                        <th>Email</th>
                                        <th>Web Address</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="manufacturer" items="${manufactures}">
                                        <tr>
                                            <td>${manufacturer.mfrNO}</td>
                                            <td>${manufacturer.shortName}</td>
                                            <td>${manufacturer.addressOne}</td>
                                            <td>${manufacturer.city}</td>
                                            <td>${manufacturer.pinCode}</td>
                                            <td>${manufacturer.mobileNo}</td>
                                            <td>${manufacturer.email}</td>
                                            <td>${manufacturer.webAddress}</td>
                                            <td>
                                                <a href="/manufacture/select?id=${manufacturer.id}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                &nbsp; &nbsp;
                                               <%--  <a href="#" onclick="deleteProduct(${manufacturer.id})">
                                                    <i class="ri-delete-bin-line side-menu__icon"></i>
                                                </a> --%>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty manufactures}">
                                        <tr>
                                            <td colspan="9" class="text-center">No manufacturers found.</td>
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

<!-- DataTables Initialization -->
<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
    function confirmDelete() {
        return confirm('Are you sure you want to delete this item?');
    }

    function deleteProduct(id) {
        if (confirm('Are you sure you want to delete this item?')) {
            $.ajax({
                url: `/manufacture/delete?id=${id}`,
                method: 'DELETE',
                success: function() {
                    alert('Manufacturer deleted successfully');
                    location.reload(); // Reload the page
                },
                error: function() {
                    alert('Error deleting Manufacturer');
                }
            });
        }
    }

    $(document).ready(function() {
        var table = $('#manufacturerTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 10
        });

        // Custom search box styling
        $('#manufacturerTable_filter input').addClass('form-control');
        $('#manufacturerTable_filter input').attr('placeholder', 'Search manufacturers...');
    });
</script>
