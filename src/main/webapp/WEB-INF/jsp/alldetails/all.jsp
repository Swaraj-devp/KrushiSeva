<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />
<link href="<c:url value='/resources/assets/css/custom.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">

<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>

<style>
    label {
        font-weight: 600 !important;
    }
    .main-content {
        margin-top: 2rem;
    }
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Customer Details</div>
                    </div>
                    <div class="card-body">
                        <jsp:include page="../successMessage/message.jsp" />
                        <!-- Customer Details Section -->
                        <div class="customer-details">
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <b><label>Customer Name:</label></b> <span>${customer.customer_name}</span>
                                </div>
                                <div class="col-md-6">
                                    <b><label>Area:</label></b> <span>${customer.area}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <b><label>Address:</label></b> <span>${customer.address}</span>
                                </div>
                                <div class="col-md-6">
                                    <b><label>Taluka:</label></b> <span>${customer.taluka}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <b><label>Mobile No:</label></b> <span>${customer.mobile_no}</span>
                                </div>
                                <div class="col-md-6">
                                    <b><label>Aadhar No:</label></b> <span>${customer.aadhar_no}</span>
                                </div>
                            </div>
                        </div>
                        <hr>
                        <!-- Total Remaining Amount and Bill History Section -->
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <h6>Total Remaining Amount</h6>
                                <p>
                                    <a href="/alldetails/details?Customer_ID=${customer.customer_ID}">${totalRemainingAmount}</a>
                                </p>
                            </div>
                          <%--   <div class="col-md-6">
                                <h6>Bill History</h6>
                                <table id="billHistoryTable" class="table table-bordered">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Date</th>
                                            <th>Online Paid</th>
                                            <th>Cash Paid</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="history" items="${billHistories}">
                                            <tr>
                                                <td><c:out value="${history.billDate}" /></td>
                                                <td><c:out value="${history.online_Payment}" /></td>
                                                <td><c:out value="${history.cash_Payment}" /></td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div> --%>
                        </div>
                    </div>
                    <a href="/customers/all"><button type="button" class="btn btn-danger btn">Back</button></a>
                    <div class="card-footer d-none border-top-0"></div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End::app-content -->

<jsp:include page="../modules/footer.jsp" />

<!-- Initialize DataTable for Bill History -->
<script>
    $(document).ready(function() {
        $('#billHistoryTable').DataTable({
            "paging": true, // Enable pagination
            "ordering": true, // Enable sorting
            "info": true, // Show table information
            "searching": true, // Enable search/filter
            "lengthChange": false, // Hide the option to change page length
            "language": {
                "search": "Filter records:", // Change placeholder text for search
            }
        });
    });
</script>
