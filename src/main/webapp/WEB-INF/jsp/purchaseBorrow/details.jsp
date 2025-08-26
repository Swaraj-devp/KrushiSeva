<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<link href="<c:url value='/resources/assets/css/custom.css'/>"
	rel="stylesheet">

	<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>

	<link href="<c:url value="/resources/assets/css/all.min.css"/>"
	rel="stylesheet">
	
	<link href="<c:url value="/resources/assets/css/bootstrap.min.css"/>"
	rel="stylesheet">


	
<style>
label {
	font-weight: 600 !important;
}
body{
 background-color: rgba(242,246, 249,1)!important;
 font-size: .813rem!important;
}
.edit-mode input, .edit-mode select {
	width: 100%;
	border: 1px solid #ced4da;
	padding: 5px 8px;
	border-radius: 4px;
	box-sizing: border-box;
}

#customerNamePlain {
margin-bottom: 10px!important;
}

#totalAmountPlain{
margin-bottom: 10px!important;
}

.plain-text{
margin-bottom: 10px!important;
}
.input-group {
	display: flex;
	align-items: center;
}

.input-group>* {
	margin-right: 10px;
}

.form-group.d-flex {
	display: flex;
	align-items: center;
}

.button-group {
	display: flex;
	gap: 10px;
	/* Adjust the gap value to increase or decrease the distance */
}

.label-value {
    display: flex;
    align-items: center;
}

.label-value label,
.label-value span {
    margin-right: 10px;
    white-space: nowrap; /* Prevent line breaks */
}
</style>


<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                <jsp:include page="../successMessage/message.jsp"/>
                    <div class="card-header justify-content-between">
                        <div class="card-title">Bill Details</div>
                        <div class="button-group">
                            <button onclick="redirectToBillHistory(${bill.id})" class="btn btn-primary btn-sm">History</button>
                            <button class="btn btn-primary btn-sm" onclick="toggleEditMode()">Edit</button>
                        </div>
                    </div>
                    <form action="/purchaseborrow/update" method="POST" onsubmit="return validateForm()">
                        <div class="card-body">
                            <!-- Profile Section -->
                            <div class="profile">
                                <h5><i class="ri-user-line side-menu__icon"></i></h5>
                                <input type="hidden" name="purchaseId" value="${bill.id}">
                                <input type="hidden" name="id" value="${bill.id}">
                                <input type="hidden" name="id" value="${bill.supplierId.id}">
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="customerName">Supplier Name:</label>&nbsp;                                            
                                            <span id="customerNamePlain">${bill.supplierId.name}</span>
                                            <input type="hidden" name="name" id="name"
                                                class="form-control d-none edit-mode" value="${bill.supplierId.name}" readonly>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="totalAmount">Total Amount:</label>&nbsp;
                                            <span id="totalAmountPlain">${bill.amount}</span>
                                            <input type="hidden" name="amount" id="totalAmount"
                                                class="form-control d-none edit-mode" value="${bill.amount}" readonly>
                                        </div>
                                    </div>
                                </div>

                                <!-- Additional Fields initially hidden -->
                                <div id="additionalFields" class="d-none">
                                    <div class="row mb-3">
                                        <div class="col-md-3">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="remainingAmount" class="mr-2">Remaining Amount:</label>
                                                <span class="plain-text" id="remainingAmount_Plain">${bill.remainingAmount}</span>
                                                <input type="text" name="remainingAmount" id="remainingAmount"
                                                    class="form-control d-none edit-mode border-0" value="${bill.remainingAmount}" readonly>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="onlinePayment" class="mr-2">OnlinePaid:</label>&nbsp;&nbsp;&nbsp;
                                                <span class="plain-text" id="onlinePayment_Plain">${bill.onlinePayment}</span>
                                                <input type="text" id="online_Payment" class="form-control d-none border-0" value="${bill.onlinePayment}" oninput="updateOnlinePayment()" readonly>
                                            </div>
                                        </div>
                                        <div class="col-md-3">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="cashPayment" class="mr-2">CashPaid:</label>&nbsp;&nbsp;&nbsp;
                                                <span class="plain-text" id="cashPayment_Plain">${bill.cashPayment}</span>
                                                <input type="text" id="cash_Payment" class="form-control d-none border-0" value="${bill.cashPayment}" oninput="updateOnlinePayment()" readonly>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <hr />
                                <!-- Product Details Section -->
                                <div class="product-details">
                                    <h6>Borrowing Details</h6>
                                    <div class="row mb-3">
                                        <div class="col-md-4">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="onlinePayment" class="mr-2">OnlinePaid:</label>&nbsp;&nbsp;&nbsp;
                                                <div class="input-group">
                                                    <span class="plain-text" id="onlinePaymentPlain">${bill.onlinePayment}</span>
                                                    <input type="text" name="online_Payment" id="onlinePayment"
                                                        class="form-control d-none edit-mode" value="${isEditMode ? 0 : bill.onlinePayment}"
                                                        oninput="updateOnlinePayment()">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="cashPayment" class="mr-2">CashPaid:</label>&nbsp;&nbsp;&nbsp;
                                                <div class="input-group">
                                                    <span class="plain-text" id="cashPaymentPlain">${bill.cashPayment}</span>
                                                    <input type="text" name="cash_Payment" id="cashPayment"
                                                        class="form-control d-none edit-mode" value="${isEditMode ? 0 : bill.cashPayment}"
                                                        oninput="updateCashPayment()">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="payStatus" class="mr-2">Pay Status:</label>&nbsp;&nbsp;&nbsp;
                                                <select name="payStatus" id="payStatus" class="form-control d-none p-0 edit-mode">
                                                    <option value="Paid" ${bill.payStatus == 'Paid' ? 'selected' : ''} class="ml-1">Paid</option>
                                                    <option value="Pending" ${bill.payStatus == 'Pending' ? 'selected' : ''} class="ml-1">Pending</option>
                                                </select>
                                                <span class="plain-text" id="payStatusPlain">${bill.payStatus}</span>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="billDate" class="mr-2">Date:</label>&nbsp;&nbsp;&nbsp;
                                                <div class="input-group">
                                                    <span class="plain-text" id="billDatePlain">${bill.date}</span>
                                                    <input type="date" name="billDate" id="billDate" class="form-control d-none edit-mode" value="${bill.date}">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="form-group d-flex align-items-center">
                                                <label for="nextPaymentStatus" class="mr-2">NextPayment </label>&nbsp;&nbsp;&nbsp;
                                                <div class="input-group">
                                                    <span class="plain-text" id="nextPaymentStatusPlain">${bill.nextPaymentStatus}</span>
                                                    <input type="date" name="nextPaymentStatus" id="nextPaymentStatus"
                                                        class="form-control d-none edit-mode" value="${bill.nextPaymentStatus}">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="card-footer text-right">
                                <button type="submit" class="btn btn-primary btn-sm">Save</button>
                                <a href="javascript:window.history.back();" class="btn btn-danger btn-sm">Cancel</a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
let isEditMode = false;
let initialOnlinePayment = parseFloat('${bill.onlinePayment}') || 0;
let initialCashPayment = parseFloat('${bill.cashPayment}') || 0;

function toggleEditMode() {
    isEditMode = !isEditMode;
    
    let formElements = document.querySelectorAll('.form-control, .plain-text');
    let additionalFields = document.getElementById("additionalFields");

    formElements.forEach(element => {
        if (element.classList.contains('form-control')) {
            element.classList.toggle('d-none', !isEditMode);
        } else if (element.classList.contains('plain-text')) {
            element.classList.toggle('d-none', isEditMode);
        }
    });

    if (isEditMode) {
        additionalFields.classList.remove("d-none");
        // Reset input fields when entering edit mode
        document.getElementById("onlinePayment").value = 0;
        document.getElementById("cashPayment").value = 0;
    } else {
        additionalFields.classList.add("d-none");
    }
}

function updateOnlinePayment() {
    let onlinePaymentField = document.getElementById("onlinePayment");
    let onlinePayment = parseFloat(onlinePaymentField.value) || 0;
    let totalOnlinePayment = initialOnlinePayment + onlinePayment;
    document.getElementById("onlinePaymentPlain").innerText = totalOnlinePayment.toFixed(2);
    calculateRemainingAmount();
}

function updateCashPayment() {
    let cashPaymentField = document.getElementById("cashPayment");
    let cashPayment = parseFloat(cashPaymentField.value) || 0;
    let totalCashPayment = initialCashPayment + cashPayment;
    document.getElementById("cashPaymentPlain").innerText = totalCashPayment.toFixed(2);
    calculateRemainingAmount();
}

function calculateRemainingAmount() {
    let onlinePaymentField = document.getElementById("onlinePayment");
    let cashPaymentField = document.getElementById("cashPayment");
    let remainingAmountField = document.getElementById("remainingAmount");
    let payStatusField = document.getElementById("payStatus");

    let onlinePayment = parseFloat(onlinePaymentField.value) || 0;
    let cashPayment = parseFloat(cashPaymentField.value) || 0;
    let remainingAmount = parseFloat('${bill.remainingAmount}') || 0;

    let newRemainingAmount = remainingAmount - (onlinePayment + cashPayment);

    if (newRemainingAmount < 0) {
        alert("Error: Remaining amount cannot be negative. Please enter a valid amount.");
        onlinePaymentField.value = 0;
        cashPaymentField.value = 0;
        newRemainingAmount = remainingAmount;
    }

    remainingAmountField.value = newRemainingAmount.toFixed(2);

    // Automatically adjust pay status based on remaining amount
    payStatusField.value = newRemainingAmount <= 0 ? "Paid" : "Pending";

    document.getElementById("remainingAmount_Plain").innerText = remainingAmountField.value;
    document.getElementById("payStatusPlain").innerText = payStatusField.value;
}

function validateForm() {
    let remainingAmountField = document.getElementById("remainingAmount");
    let remainingAmount = parseFloat(remainingAmountField.value) || 0;

    if (remainingAmount < 0) {
        alert("Error: Remaining amount cannot be negative. Please adjust the payment amounts.");
        return false;
    }

    return true;
}


   
</script>

<script>
function redirectToBillHistory(billId) {
    window.location.href = '/purchaseborrow/bill_History?id=' + billId;
}
</script>

<jsp:include page="../modules/footer.jsp" />
