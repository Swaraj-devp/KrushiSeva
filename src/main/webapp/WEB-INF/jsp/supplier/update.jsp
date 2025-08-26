<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />
<link href="<c:url value='/resources/assets/css/custom.css'/>"
	rel="stylesheet">
<link href="<c:url value=" /resources/assets/css/all.min.css" />"
	rel="stylesheet">
<!-- <link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">


 -->
<!-- Start::app-content -->
<div class="main-content app-content">
	<div class="container-fluid my-2">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Supplier Details</div>
					</div>
					<div class="card-body">
						<jsp:include page="../successMessage/message.jsp" />
						<!-- Supplier Form Section -->
						<form action="<c:url value='/suppliers/update'/>" method="post">
							<div class="row">
								<div class="col-xl-4 mb-3">
									<label for="name" class="form-label"> Supplier Name:</label> <input type="hidden"
										class="form-control inp_krushi" id="id" name="id"
										value="${supplier.id}" readonly> <input type="text"
										class="form-control inp_krushi" id="name" name="name"
										value="${supplier.name}">
								</div>

								<div class="col-xl-4 mb-3">
									<label for="address" class="form-label">Address:</label> <input type="text"
										class="form-control inp_krushi" id="address" name="address"
										value="${supplier.address}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="state" class="form-label">State:</label> <input type="text"
										class="form-control inp_krushi" id="state" name="state"
										value="${supplier.state}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="city" class="form-label">City:</label> <input type="text"
										class="form-control inp_krushi" id="city" name="city"
										value="${supplier.city}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="pincode" class="form-label">Pin Code:</label> <input type="text"
										class="form-control inp_krushi" id="pincode" name="pincode"
										value="${supplier.pincode}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="email" class="form-label">Email:</label> <input type="email"
										class="form-control inp_krushi" id="email" name="email"
										value="${supplier.email}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="mobileNo" class="form-label">Mobile No:</label> <input type="text"
										class="form-control inp_krushi" id="mobileNo" name="mobileNo"
										value="${supplier.mobileNo}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="adharCardNo" class="form-label">Adhar Card No:</label> <input
										type="text" class="form-control inp_krushi" id="adharCardNo"
										name="adharCardNo" value="${supplier.adharCardNo}">
								</div>



								<div class="col-xl-4 mb-3">
									<label for="gstNo" class="form-label">GST No:</label> <input type="text"
										class="form-control inp_krushi" id="gstNo" name="gstNo"
										value="${supplier.gstNo}">
								</div>
								<div class="col-xl-4 mb-3">
									<label for="gstType" class="form-label">GST Type:</label> <select
										class="form-control inp_krushi pt-1" id="gstType"
										name="gstType">
										<option value="${supplier.gstType}">${supplier.gstType}</option>
										<option value="SGST">SGST</option>
										<option value="CGST">CGST</option>
									</select>
								</div>
								<div class="col-xl-4 mb-3">
									<label for="status" class="form-label">Status</label> <select
										style="font-size: 13px !important;"
										style="font-size: 13px !important;"
										class="form-control inp_krushi p-1" id="status" name="status">
										<option value="active">Active</option>
										<option value="inactive">Inactive</option>
									</select>
								</div>
								<div class="col-xl-12">
									<button type="submit" class="btn btn-primary p-1">Update</button>
									<a href="/suppliers/all"><button type="button"
											class="btn btn-danger">Cancel</button></a>
								</div>
							</div>
						</form>
					</div>
					<div class="card-footer d-none border-top-0"></div>
				</div>
			</div>
		</div>
	</div>
</div>
<!-- End::app-content -->

<jsp:include page="../modules/footer.jsp" />