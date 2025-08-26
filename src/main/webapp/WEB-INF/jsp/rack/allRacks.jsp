<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-0 mx-1">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12 ">
                <div class="card custom-card shadow-sm">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">ALL Racks</h5>
                        <jsp:include page="../successMessage/message.jsp"/>
                        <a href="/addForm" class="btn btn-primary btn-sm">Add Rack</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="rackTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Rack Name</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="rack" items="${item}">
                                        <tr>
                                            <td>${rack.rackNo}</td>
                                            <td>
                                                <a href="/addForm/select?id=${rack.id}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                &nbsp;&nbsp; 
                                                <a href="delete?id=${rack.id}" onclick="return confirmDelete()">
                                                    <i class="ri-delete-bin-line side-menu__icon"></i>
                                                </a>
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
<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
    $(document).ready(function() {
        // Initialize DataTable
        var table = $('#rackTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 7
        });

        // Custom search box styling
        $('#rackTable_filter input').addClass('form-control');
        $('#rackTable_filter input').attr('placeholder', 'Search racks...');
    });

    function confirmDelete() {
        return confirm('Are you sure you want to delete this item?');
    }
</script>
