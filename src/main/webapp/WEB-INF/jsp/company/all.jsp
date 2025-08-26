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
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Companies</h5>
                        <a href="/companies/addCompanyForm" class="btn btn-primary btn-sm">Add Company</a>
                    </div>
                    <div class="card-body p-0">
                        <jsp:include page="../successMessage/message.jsp"/>
                        <div class="table-responsive">
                            <table id="companyTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Company Name</th>
                                        <th>Mobile</th>
                                        <th>BstNo</th>
                                        <th>CstNo</th>
                                        <th>GstNo</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="company" items="${companyList}">
                                        <tr>
                                            <td><a href="/companies/details?id=${company.id}">${company.company_Name}</a></td>
                                            <td>${company.telephone_No}</td>
                                            <td>${company.bstNo}</td>
                                            <td>${company.cstNo}</td>
                                            <td>${company.gstNo}</td>
                                            <td>
                                                <a href="/companies/select-company?id=${company.id}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                &nbsp; &nbsp;
                                                <a href="/companies/delete-company?id=${company.id}" onclick="return confirm('Are you sure you want to delete this company?');">
                                                    <i class="ri-delete-bin-line side-menu__icon"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    <div class="text-center">
                        <h3 class="text-success">${msg}</h3>
                        <h3 class="text-danger">${errorMsg}</h3>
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
        var table = $('#companyTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 10
        });

        // Custom search box styling
        $('#companyTable_filter input').addClass('form-control');
        $('#companyTable_filter input').attr('placeholder', 'Search companies...');
    });
</script>
