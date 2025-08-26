<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<style>
    .red-text {
        color: red;
    }
</style>


 <link
	href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>"
	rel="stylesheet">
<link href="<c:url value="/resources/assets/css/all.min.css"/>"
	rel="stylesheet">

<script
	src="<c:url value="/resources/assets/jquery.dataTables.min.js"/>"></script>
<script src="<c:url value="/resources/assets/jquery-3.7.0.min.js"/>"></script>



<!-- Link to DataTable and jQuery CDN -->
<!-- <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css"> -->
<!-- <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script> -->

<div class="main-content app-content">
    <div class="my-2 mx-2">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card shadow-sm">
                <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Borrowing List</h5>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <table id="borrowingTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <!-- Custom header row with search inputs -->
                                    <tr>
                                        <th>Supplier Name</th>
                                        <th>Amount</th>
                                        <th>Paid Amount</th>
                                        <th>Remaining Amount</th>
                                        <th>Payment Status</th>
                                        <th>Date</th>
                                        <th>Next Payment Status</th>
                                    </tr>
                                    <!-- New row for search input boxes -->
                                   
                                </thead>
                                <tbody>
                                    <c:if test="${empty itemList}">
                                        <tr>
                                            <td colspan="7" class="text-center red-text">No pending bills</td>
                                        </tr>
                                    </c:if>
                                    <c:forEach var="bill" items="${itemList}">
                                        <tr>
                                            <td><a href="/purchaseborrow/details?id=${bill.id}" class="details">${bill.supplierId.name}</a></td>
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
                    <hr>
                    <div class="card-footer border-top-0 text-end">
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../modules/footer.jsp" />

<!-- Initialize DataTable and setup individual column search -->
<script>
    $(document).ready(function() {
        // Initialize DataTable
        var table = $('#borrowingTable').DataTable({
            "paging": true,           // Enable pagination
            "ordering": true,         // Enable sorting
            "info": true,             // Show table information
            "searching": true,        // Enable global search
            "lengthChange": false,    // Hide the option to change page length
            "language": {
                "search": "Filter records:",  // Customize search placeholder
            }
        });

        // Setup - add a text input to each header cell for column-specific search
        $('.filter-row th input').on('keyup change', function() {
            var colIndex = $(this).parent().index(); // Get column index
            table.column(colIndex).search(this.value).draw(); // Perform search on the specific column
        });
    });
</script>
