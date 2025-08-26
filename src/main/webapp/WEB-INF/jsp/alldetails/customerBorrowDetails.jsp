<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="../modules/header.jsp" />

<!-- Link to DataTable CSS -->
<link href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>"
	rel="stylesheet">
	<link href="<c:url value="/resources/assets/css/all.min.css"/>"
	rel="stylesheet">
	
	
	<script
	src="<c:url value="/resources/assets/jquery.dataTables.min.js"/>"></script>
	<script
	src="<c:url value="/resources/assets/jquery-3.7.0.min.js"/>"></script>
	

<div class="main-content app-content">
    <div class="my-2 mx-2">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card shadow-sm">
                 <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Customer History</h5>
                    </div>
                    <div class="card-body p-0">
                     <jsp:include page="../successMessage/message.jsp"/>
                        <div class="row">
                            <!-- Customer History Table -->
                            <div class="col-md-9">
                                <div class="table-responsive">
                                    <table id="customerHistoryTable" class="table table-bordered table-striped mb-0">
                                        <thead class="table-dark">
                                            <tr>
                                                <th>Customer Name</th>
                                                <th>Amount</th>
                                                <th>Paid Amount</th>
                                                <th>Remaining Amount</th>
                                                <th>Online Paid</th>
                                                <th>Cash Paid</th>
                                                <th>Sell Type</th>
                                                <th>Payment Type</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="bill" items="${bills}">
                                                <tr>
                                                    <td>${bill.customerId.customer_name}</td>
                                                    <td>${bill.amount}</td>
                                                    <td>${bill.paidAmount}</td>
                                                    <td>${bill.remainingAmount}</td>
                                                    <td>${bill.onlinePayment}</td>
                                                    <td>${bill.cashPayment}</td>
                                                    <td>${bill.sellType}</td>
                                                    <td>${bill.paymentType}</td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>

                            <!-- Product History Table -->
                            <div class="col-md-3">
                                <div class="table-responsive">
                                    <table id="productHistoryTable" class="table table-bordered table-striped mb-0">
                                        <thead class="table-dark">
                                            <tr>
                                                <th>Product Name</th>
                                                <th>Date</th>
                                                <th>Quantity</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="history" items="${histories}">
                                                <tr>
                                                    <td>${history.productId.productName}</td>
                                                    <td>${history.date}</td>
                                                    <td>${history.quantity}</td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <hr>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<!-- Include jQuery and DataTables scripts -->

<!-- Initialize DataTables -->
<script>
    $(document).ready(function() {
        $('#customerHistoryTable').DataTable({
            "paging": true,
            "ordering": true,
            "info": true,
            "searching": true,
            "lengthChange": false,
            "language": {
                "search": "Filter records:",
            }
        });

        $('#productHistoryTable').DataTable({
            "paging": true,
            "ordering": true,
            "info": true,
            "searching": true,
            "lengthChange": false,
            "language": {
                "search": "Filter records:",
            }
        });
    });
</script>
