<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/all.min.css'/>"
	rel="stylesheet">
<link
	href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>"
	rel="stylesheet">

<style>
.red-text {
	color: red;
}

.dataTables_filter input {
	margin: 0px !important;
}
</style>

<!-- Content Section -->
<div class="main-content app-content">
	<div class="my-2 mx-2">
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card shadow-sm" style="padding: 10px">
					<div
						class="card-header d-flex justify-content-between align-items-center">
						<c:if test="${not empty transactions}">
							<h5 class="card-title mb-0">Borrowing Records for:
								${transactions[0].customerId.customer_name}</h5>
							<a
								href="<c:url value='/remaining/collectPayment?customerId=${transactions[0].customerId.customer_ID}'/>"
								class="btn btn-primary btn-sm"> Collect Payment </a>


						</c:if>
					</div>

					<div class="card-body p-0">
						<jsp:include page="../successMessage/message.jsp" />
						<div class="table-responsive">
							<table id="borrowingTable"
								class="table table-bordered table-striped mb-0">
								<thead class="table-dark">
									<tr>
										<th>Date</th>

										<th>Online Payment</th>
										<th>Cash Payment</th>
										<th>Paid Amount</th>
										<th>Remaining Amount</th>


									</tr>

								</thead>
								<tbody>
									<c:if test="${empty transactions}">
										<tr>
											<td colspan="5" class="text-center red-text">No pending
												bills</td>
										</tr>
									</c:if>

									<c:forEach var="bill" items="${transactions}">
										<tr>
											<td>${bill.date}</td>

											<td>${bill.onlinePayment}</td>
											<td>${bill.cashPayment}</td>
											<td>${bill.paidAmount}</td>
											<td>${bill.remainingAmount}</td>

											<c:set var="RemainingAmount" value="${bill.remainingAmount}" />
										</tr>
									</c:forEach>


									<!-- Total Row -->
									<tr class="table-active">
										<td><strong>Total:</strong></td>
										<td></td>
										<!-- Leave empty for Online Payment -->
										<td></td>
										<!-- Leave empty for Cash Payment -->
										<td>${totalPaidAmount}</td>
										<td>${RemainingAmount}</td>
									</tr>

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
<script
	src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
	$(document).ready(
			function() {
				$('#borrowingTable').DataTable({
					"paging" : true,
					"searching" : true,
					"ordering" : true,
					"info" : true,
					"lengthChange" : true,
					"pageLength" : 10,
					"language" : {
						"infoEmpty" : "", // Suppress empty info message
						"zeroRecords" : "", // Suppress zero records message
						"infoFiltered" : "", // Suppress filtered info message
						"error" : "" // Suppress error messages
					},
					"error" : function(settings, techNote, message) {
						// Optionally log it to console
						console.error(message);
					}
				});

				// Custom search box styling
				$('#borrowingTable_filter input').addClass('form-control');
				$('#borrowingTable_filter input').attr('placeholder',
						'Search borrowing records...');
			});
</script>


