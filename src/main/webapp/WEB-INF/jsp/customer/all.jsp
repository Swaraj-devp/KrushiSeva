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
                        <h5 class="card-title mb-0">Customer List</h5>
                        <a href="/customers/addCustomerForm" class="btn btn-primary btn-sm">Add Customer</a>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="customerTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Customer Name</th>
                                        <th>Area</th>
                                        <th>Mobile No</th>
                                        <th>Opening Balance</th>
                                        <th>Interest</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="customer" items="${customerList}">
                                        <tr>
                                            <td><a href="/customers/details?Customer_ID=${customer.customer_ID}">${customer.customer_name}</a></td>
                                            <td>${customer.area}</td>
                                            <td>${customer.mobile_no}</td>
                                            <td>${customer.opening_balance}</td>
                                            <td>${customer.interest}</td>
                                            <td>
                                                <a href="/customers/select-customer?Customer_ID=${customer.customer_ID}">
                                                    <i class="ri-pencil-line side-menu__icon"></i>
                                                </a>
                                                &nbsp; &nbsp;
                                               <%--  <a href="/customers/delete-customer?Customer_ID=${customer.customer_ID}" onclick="return confirm('Are you sure you want to delete this customer?');">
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
        var table = $('#customerTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 10
        });

        // Custom search box styling
        $('#customerTable_filter input').addClass('form-control');
        $('#customerTable_filter input').attr('placeholder', 'Search customers...');
    });
</script>
