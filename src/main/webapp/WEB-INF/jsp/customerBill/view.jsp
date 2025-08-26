<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">
<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>

<div class="main-content app-content">
    <div class="my-4 mx-2">
        <h5>Bills for ${customerName} on ${selectedDate}</h5>
        <div class="table-responsive">
            <table id="billsTable" class="table table-bordered">
                <thead>
                    <tr>
                        <th>Bill No</th>
                        <th>Amount</th>
                        <th>Paid Amount</th>
                        <th>Remaining Amount</th>
                        <th>Payment Status</th>
                        <th>Payment Type</th>
                        <th>Sell Type</th>
                        <th>Online Payment</th>
                        <th>Cash Payment</th>
                        <th>Next Payment Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="bill" items="${bills}">
                        <tr>
                            <td>${bill.billNo}</td>
                            <td>${bill.amount}</td>
                            <td>${bill.paidAmount}</td>
                            <td>${bill.remainingAmount}</td>
                            <td>${bill.payStatus}</td>
                            <td>${bill.paymentType}</td>
                            <td>${bill.sellType}</td>
                            <td>${bill.onlinePayment}</td>
                            <td>${bill.cashPayment}</td>
                            <td>${bill.nextPaymentStatus}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <hr>
        <h5>Product History</h5>
        <div class="table-responsive">
            <table id="customerHistoryTable" class="table table-bordered">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Amount</th>
                        <th>Quantity</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="history" items="${histories}">
                        <tr>
                            <td>${history.productId.productName}</td>
                            <td>${history.amount}</td>
                            <td>${history.quantity}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <button class="btn btn-success btn-sm me-1 btn-w-xs" type="button" onclick="generateInvoice()">Generate Invoice</button>
</div>

<jsp:include page="../modules/footer.jsp" />

<script>
    $(document).ready(function() {
        // Initialize DataTables
        $('#billsTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 7
        });

        $('#customerHistoryTable').DataTable({
            "paging": true,
            "searching": true,
            "ordering": true,
            "info": true,
            "lengthChange": true,
            "pageLength": 7
        });

        // Custom search box styling
        $('#billsTable_filter input').addClass('form-control').attr('placeholder', 'Search bills...');
        $('#customerHistoryTable_filter input').addClass('form-control').attr('placeholder', 'Search products...');
    });

    function generateInvoice() {
        let formData = {
            customerName: '${customerName}' || null,
            billDate: '${selectedDate}' || null,
            totalAmount: 0,
            bills: [],
            billNo: null,
            products: []
        };

        // Collect bill details
        $("#billsTable tbody tr").each(function(index) {
            let billNo = $(this).find("td:eq(0)").text() || null;
            let billAmount = parseFloat($(this).find("td:eq(1)").text()) || 0;

            let bill = {
            		srNo: index + 1,  // Adding serial number starting from 1
                billNo: billNo,
                amount: billAmount,
                paidAmount: $(this).find("td:eq(2)").text() || null,
                remainingAmount: $(this).find("td:eq(3)").text() || null,
                payStatus: $(this).find("td:eq(4)").text() || null,
                paymentType: $(this).find("td:eq(5)").text() || null,
                sellType: $(this).find("td:eq(6)").text() || null,
                onlinePayment: $(this).find("td:eq(7)").text() || null,
                cashPayment: $(this).find("td:eq(8)").text() || null,
                nextPaymentStatus: $(this).find("td:eq(9)").text() || null
            };

            formData.bills.push(bill);

            if (!formData.billNo) {
                formData.billNo = billNo;
            }

            formData.totalAmount += billAmount;
        });

        // Collect product history details
        $("#customerHistoryTable tbody tr").each(function(index) {
            let product = {
            		srNo: index + 1,  // Adding serial number starting from 1
                itemName: $(this).find("td:eq(0)").text() || null,
                amount: $(this).find("td:eq(1)").text() || null,
                quantity: $(this).find("td:eq(2)").text() || null
            };
            formData.products.push(product);
        });

        // Log the data for verification
        console.log(formData)


        $.ajax({
            type: "POST",
            url: "/generate-invoice-2",
            contentType: "application/json",
            data: JSON.stringify(formData),
            xhrFields: {
                responseType: 'blob'
            },
            success: function(response) {
                const blob = new Blob([response], { type: 'application/pdf' });
                const url = window.URL.createObjectURL(blob);

                window.open(url, '_blank');
                setTimeout(() => {
                    window.URL.revokeObjectURL(url);
                }, 100);

                console.log("Invoice generated successfully!");
            },
            error: function(xhr, status, error) {
                console.error("Error details:", xhr.responseText);
                alert("Error generating invoice: " + error);
            }
        });
    }

</script>
