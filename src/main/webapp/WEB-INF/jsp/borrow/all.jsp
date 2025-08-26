<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<style>
    .red-text {
        color: red;
    }
</style>

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-2 mx-2">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card shadow-sm" style="padding:10px">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Borrowing List</h5>
                    </div>
                    <div class="card-body p-0">
                        <jsp:include page="../successMessage/message.jsp"/>
                        <div class="table-responsive">
                            <table id="borrowingTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Customer ID</th>
                                        <th>Amount</th>
                                        <th>Paid Amount</th>
                                        <th>Remaining Amount</th>
                                        <th>Payment Status</th>
                                        <th>Date</th>
                                        <th>Next Payment Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:if test="${empty itemList}">
                                        <tr>
                                            <td colspan="7" class="text-center red-text">No pending bills</td>
                                        </tr>
                                    </c:if>
                                    <c:forEach var="bill" items="${itemList}">
                                        <tr>
                                            <td><a href="/borrow/details?id=${bill.id}" class="details">${bill.customerId.customer_name}</a></td>
                                            <td>${bill.amount}</td>
                                            <td>${bill.paidAmount}</td>
                                            <td>${bill.remainingAmount}</td>
                                            <td>${bill.payStatus}</td>
                                            <td>${bill.date}</td>
                                            <td>${bill.nextPaymentStatus}</td>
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

<!-- Include jQuery and DataTables JS -->
<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
    $(document).ready(function() {
        $('#borrowingTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 10
        });

       
        $('#borrowingTable_filter input').addClass('form-control');
        $('#borrowingTable_filter input').attr('placeholder', 'Search borrowing records...');
    });
</script> 
