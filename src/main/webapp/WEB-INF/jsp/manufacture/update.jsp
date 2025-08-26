<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<style>
.select {
	color: #d9dde2 !important;
}
</style>

<div class="main-content app-content">
	<div class="container-fluid my-4">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Update Manufacturer</div>
						<jsp:include page="../successMessage/message.jsp" />
					</div>
					<div class="card-body">
						<form action="/manufacture/update" method="post"
							onsubmit="return validateForm()">
							<div class="row">

								<!-- MFR No Field (Required) -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="mfrNo" class="form-label">MFR No</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control inp_krushi" id="mfrNo" name="mfrNO"
											placeholder="Enter MFR No" required
											value="${manuFacture.mfrNO}"
											onkeyup="clearErrorMessage('mfrNo', 'mfrNoError')"> <small
											id="mfrNoError" style="color: red; display: none;">Please
											enter MFR No.</small>
									</div>
								</div>

								<!-- Short Name Field (Required) -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="shortName" class="form-label">Short Name</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control inp_krushi" id="shortName"
											name="shortName" placeholder="Enter Short Name" required
											value="${manuFacture.shortName}"
											onkeyup="clearErrorMessage('shortName', 'shortNameError')">
										<small id="shortNameError" style="color: red; display: none;">Please
											enter Short Name.</small>
									</div>
								</div>

								<!-- Optional Address Field -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="address" class="form-label">Address</label> <input
											type="text" class="form-control inp_krushi" id="address"
											name="addressOne" placeholder="Enter Address"
											value="${manuFacture.addressOne}">
									</div>
								</div>

								<!-- Optional City Field -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="city" class="form-label">City</label> <input
											type="text" class="form-control inp_krushi" id="city"
											name="city" placeholder="Enter City"
											value="${manuFacture.city}">
									</div>
								</div>

								<!-- Optional Pincode Field -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="pincode" class="form-label">Pincode</label> <input
											type="text" class="form-control inp_krushi" id="pincode"
											name="pinCode" placeholder="Enter Pincode" pattern="\d{6}"
											title="6 digits required" maxlength="6" minlength="6" value="${manuFacture.pinCode}">
									</div>
								</div>

								<!-- Optional Mobile Number Field -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="mobileNo" class="form-label">Mobile No</label> <input
											type="text" class="form-control inp_krushi" id="mobileNo"
											name="mobileNo" placeholder="Enter Mobile No"
											pattern="\d{10}"  maxlength="10" minlength="10" title="10 digits required"
											value="${manuFacture.mobileNo}">
									</div>
								</div>

								<!-- Optional Email Field -->
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="email" class="form-label">Email</label> <input
											type="email" class="form-control inp_krushi" id="email"
											name="email" placeholder="Enter Email"
											value="${manuFacture.email}">
									</div>
								</div>


								<div class="col-xl-4">
									<div class="mb-3">
										<label for="WebAddress" class="form-label">webAddress</label> <input
											type="email" class="form-control inp_krushi" id="webAddress"
											name="webAddress" placeholder="Enter webAddress"
											value="${manuFacture.webAddress}">
									</div>
								</div>

								<div class="col-xl-12">
									<input type="hidden" name="id" value="${manuFacture.id}" />
									<!-- Add hidden ID field -->
									<button class="btn btn-primary btn-sm" type="submit">Update</button>
									&nbsp;&nbsp;&nbsp;&nbsp; <a href="javascript:history.back()">
										<button type="button" class="btn btn-danger btn-sm">Cancel</button>
									</a>
								</div>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</div>

<jsp:include page="../modules/footer.jsp" />

<!-- Validation Scripts -->
<script type="text/javascript">
	function validateForm() {
		let isValid = true;

		// Validate MFR No
		const mfrNo = document.getElementById('mfrNo').value.trim();
		if (!mfrNo) {
			document.getElementById('mfrNoError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('mfrNoError').style.display = 'none';
		}

		// Validate Short Name
		const shortName = document.getElementById('shortName').value.trim();
		if (!shortName) {
			document.getElementById('shortNameError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('shortNameError').style.display = 'none';
		}

		return isValid;
	}

	// Clear error message on keyup
	function clearErrorMessage(inputId, errorId) {
		const input = document.getElementById(inputId).value.trim();
		if (input) {
			document.getElementById(errorId).style.display = 'none';
		}
	}
</script>
