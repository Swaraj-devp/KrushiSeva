<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<style>
    .red-text {
        color: red;
    }
    
    body{
    background-color: rgb(242 246 249)!important;
    }
</style>

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-2 mx-2">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card shadow-sm">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">
                            Collect Payment for: ${customer.customer_name}
                        </h5>
                    </div>

                    <div class="card-body p-0">
                        <jsp:include page="../successMessage/message.jsp"/>
                        <form id="paymentForm" action="<c:url value='/remaining/processPayment'/>" method="post">
                            <!-- Hidden Input for Customer ID -->
                            <input type="hidden" name="customer_ID" value="${customer.customer_ID}">

                            <!-- Form fields in a single row -->
                            <div class="row m-3">
                                <div class="col-lg-3 col-md-6 mb-3">
                                    <label for="paymentAmount">Remaining Amount</label>
                                    <input type="text" name="remainingAmount" class="form-control inp_krushi"
                                           value="${customer.remainingAmount}" required>
                                </div>
                                
                                <div class="col-lg-3 col-md-6 mb-3">
                                    <label for="paymentDate">Payment Date</label>
                                    <input type="date" id="paymentDate" name="paymentDate" class="form-control inp_krushi" required>
                                </div>
                                
                                <div class="col-lg-3 col-md-6 mb-3">
                                    <label for="onlinePayment">Online Payment</label>
                                    <input type="text" id="onlinePayment" name="onlinePayment" class="form-control inp_krushi" placeholder="Enter Online Pay Amount">
                                </div>
                                
                                <div class="col-lg-3 col-md-6 mb-3">
                                    <label for="cashPayment">Cash Payment</label>
                                    <input type="text" id="cashPayment" name="cashPayment" class="form-control inp_krushi" placeholder="Enter Cash Pay Amount">
                                </div>
                            </div>

                            <!-- Submit Button -->
                            <div class="text-center m-3">
                                <button type="submit" class="btn btn-success btn-sm">Submit Payment</button>
                            </div>
                        </form>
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
        // Set today's date as default for the payment date
        const today = new Date().toISOString().split('T')[0];
        document.getElementById('paymentDate').value = today;

        // Set default value of 0 for empty amount fields on form submit
        $('#paymentForm').on('submit', function() {
            const onlinePayment = document.getElementById('onlinePayment');
            const cashPayment = document.getElementById('cashPayment');
            
            if (!onlinePayment.value) {
                onlinePayment.value = 0;
            }
            if (!cashPayment.value) {
                cashPayment.value = 0;
            }
        });
    });
</script>
