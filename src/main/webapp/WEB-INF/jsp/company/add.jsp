<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />

<!-- Start::app-content -->
<div class="main-content app-content">
	<div class="container-fluid my-5">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Add company</div>
						<jsp:include page="../successMessage/message.jsp" />

					</div>

					<div class="card-body">
						<jsp:include page="../successMessage/message.jsp" />
						<form action="/companies" method="post"
							onsubmit="return validateForm()">
							<div class="row">

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="companyName" class="form-label">Company
											Name</label> <span style="color: red;">*</span> <input type="text"
											class="form-control inp_krushi" id="companyName"
											name="company_Name"
											placeholder=" ABC Pharmaceuticals Pvt. Ltd."
											onkeyup="clearErrorMessage('companyName', 'companyNameError')"
											pattern="[A-Za-z\s]+"
											title="Only letters and spaces are allowed"> <small
											id="companyNameError" style="color: red; display: none;">Please
											Enter Company Name.</small>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="address" class="form-label">Address</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control inp_krushi" id="address" name="address"
											placeholder=" 123, ABC Street, Mumbai"
											onkeyup="clearErrorMessage('address', 'addressError')">
										<small id="addressError" style="color: red; display: none;">Please
											Enter Address </small>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="city" class="form-label">City</label> <input
											type="text" class="form-control inp_krushi" id="city"
											name="city" placeholder=" Mumbai">
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="pincode" class="form-label">Pincode</label> <input
											type="text" class="form-control inp_krushi" id="pincode"
											name="pincode" placeholder=" 400053" minlength=6 maxlength=6>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="telephone_No" class="form-label">Mobile No</label>
										<input type="text" class="form-control inp_krushi"
											id="telephone_No" name="telephone_No"
											placeholder=" 98745633210" oninput="validateMobileNo(this)">
									</div>
								</div>
								
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="email" class="form-label">Email</label> <span
											style="color: red;">*</span> <input type="email"
											class="form-control inp_krushi" id="email" name="email"
											placeholder=" info@abcpharma.com"
											onkeyup="clearErrorMessage('email', 'emailError')"> <small
											id="emailError" style="color: red; display: none;">Please
											Enter Email Id </small> <small id="emailRegError" style="color: red">Please
											Enter Valid Mail Id</small>
									</div>
								</div>
								
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="web_Address" class="form-label">Web
											Address</label> <input type="text" class="form-control inp_krushi"
											id="web_Address" name="web_Address"
											placeholder=" www.abcpharma.com">
									</div>
								</div>

								




								<div class="col-xl-4">
									<div class="mb-3">
										<label for="state" class="form-label">State</label> <input
											type="text" class="form-control inp_krushi" id="state"
											name="state" placeholder=" Maharashtra">
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="licsno1" class="form-label">License No 1</label> <input
											type="text" class="form-control inp_krushi" id="licsno1"
											name="licsNo1" placeholder=" MH/1234567">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="licsno2" class="form-label">License No 2</label> <input
											type="text" class="form-control inp_krushi" id="licsno2"
											name="licsNo2" placeholder=" MH/7654321">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="licsno3" class="form-label">License No 3</label> <input
											type="text" class="form-control inp_krushi" id="licsno3"
											name="licsNo3" placeholder=" MH/8765432">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="licsno4" class="form-label">License No 4</label> <input
											type="text" class="form-control inp_krushi" id="licsNo4"
											name="licsNo4" placeholder=" MH/9876543">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="licsno5" class="form-label">License No 5</label> <input
											type="text" class="form-control inp_krushi" id="licsNo5"
											name="licsNo5" placeholder=" MH/6543210">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="bstno" class="form-label">BST No</label> <input
											type="text" class="form-control inp_krushi" id="bstno"
											name="bstNo" placeholder=" BST/0123456789">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="cstno" class="form-label">CST No</label> <input
											type="text" class="form-control inp_krushi" id="cstno"
											name="cstNo" placeholder=" CST/9876543210">
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="gstno" class="form-label">GST No</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control inp_krushi" id="gstno" name="gstNo"
											placeholder=" 27AAACB1234F1ZV"
											onkeyup="clearErrorMessage('gstno', 'gstnoError')"
											maxlength="15" minlength="15"> <small id="gstnoError"
											style="color: red; display: none;">Please Enter GST
											No</small>
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="callforservices" class="form-label">Call
											for Services</label> <input type="text"
											class="form-control inp_krushi" id="callforservices"
											name="callForServices" placeholder=" 9876543210"
											maxlength="10" oninput="validateMobileNo(this)">

									</div>
								</div>

								<div class="col-xl-12">
									<button class="btn btn-primary btn-sm" type="submit">Submit</button>
									<a href="javascript:history.back()">
										<button type="button" class="btn btn-danger btn-sm">Cancel</button>
									</a>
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


<!--   /*  start Validation ***   */ -->

<script type="text/javascript">
	function validateForm() {
		let isValid = true;

		// Validate Customer Name
		const comName = document.getElementById('companyName').value.trim();
		if (!comName) {
			document.getElementById('companyNameError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('companyNameError').style.display = 'none';
		}

		const adr = document.getElementById('address').value.trim();
		if (!adr) {
			document.getElementById('addressError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('companyNameError').style.display = 'none';
		}

		const email = document.getElementById('email').value.trim();
		if (!email) {
			document.getElementById('emailError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('emailError').style.display = 'none';
		}

		const gstno = document.getElementById('gstno').value.trim();
		if (!gstno) {
			document.getElementById('gstnoError').style.display = 'block';
			isValid = false;
		} else {
			document.getElementById('gstnoError').style.display = 'none';
		}

		return isValid;
	}

	// Attach event listener to the Submit button
	document.getElementById('myForm').addEventListener('submit',
			function(event) {
				if (!validateForm()) {
					event.preventDefault(); // Prevent form submission if validation fails
				}
			});

	// Function to clear error message on keyup
	function clearErrorMessage(inputId, errorId) {
		const input = document.getElementById(inputId).value.trim();
		if (input) {
			document.getElementById(errorId).style.display = 'none';
		}
	}

	function validateMobileNo(input) {
		input.value = input.value.replace(/\D/g, ''); // Remove non-numeric characters
	}
</script>
<!-- ********    End Validation     ********* -->


<script>
	var emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
	document.getElementById("emailRegError").style.display = "none";
	$("#email").on("blur", function() { // 'blur' is better than 'mouseout' for input validation
		var email = $(this).val();

		if (email === "") {
			$("#emailRegError").css("display", "none");
		} else if (emailRegex.test(email)) {
			$("#emailRegError").css("display", "none");
		} else {
			$("#emailRegError").css("display", "block");
		}
	});
</script>