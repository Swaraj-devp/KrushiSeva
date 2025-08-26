<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="../modules/header.jsp" />


<script src="<c:url value="/resources/assets/jquery-3.6.0.min.js"/>"></script>


<link
	href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>"
	rel="stylesheet">
<link href="<c:url value="/resources/assets/css/all.min.css"/>"
	rel="stylesheet">

<script src="<c:url value="/resources/assets/bootstrap.min.css"/>"></script>
<script src="<c:url value="/resources/assets/font-awesome.min.css"/>"></script>

<script src="<c:url value="/resources/assets/jquery-3.7.0.min.js"/>"></script>


<script
	src="<c:url value="/resources/assets/jquery.dataTables.min.js"/>"></script>

<script src="<c:url value="/resources/assets/popper.min.js"/>"></script>
<script src="<c:url value="/resources/assets/bootstrap.min.js"/>"></script>
<script src="<c:url value="/resources/assets/bootstrap.bundle.min.js"/>"></script>



<style>
body {
	background-color: rgba(242, 246, 249, 1) !important;
	font-size: 13.008px !important;
}

.custom-width {
	width: 98% !important; /* Adjust the width of the input fields */
}

hr {
	width: 97% !important;
}

.custom-option {
	color: #888 !important; /* Adjust as needed */
	opacity: 0.5 !important;
	margin-top: 5px !important;
	font-size: 15px !important;
}
</style>

<div class="main-content app-content">
	<div class="container-fluid my-2">
		<!-- Start:: row-1 -->
		<div class="row">
			<div class="col-xl-12">
				<div class="card custom-card">
					<div class="card-header justify-content-between">
						<div class="card-title">Add Products</div>
					</div>
					<div class="card-body">
						<jsp:include page="../successMessage/message.jsp" />
						<form action="/products" method="post" id="productForm"
							onsubmit="return validateForm()">
							<div class="row">
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="productname" class="form-label">Product
											Name</label> <span style="color: red;">*</span> <input type="text"
											class="form-control custom-width custom-placeholder inp_krushi "
											id="productname" name="productName" placeholder="karate"
											pattern="[A-Za-z\s]+"
											onkeyup="clearErrorMessage('productname', 'proError')"
											title="Product Name should contain only letters and spaces.">
										<small id="proError" style="color: red; display: none;">Please
											Enter Product Name.</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="manufacture" class="form-label">Manufacture</label>
										<span style="color: red;">*</span>
										<div class="input-group">
											<select style="width: 80% !important;"
												class="form-control custom-width form-select-lg inp_krushi"
												id="manufacture" name="manuFacture">
												<option class="custom-option" disabled selected="selected"
													style="color: red !important;" value="">Select
													Manufacture</option>

												<c:forEach var="manufacturer" items="${shortnames}">
													<option value="${manufacturer.id} ">${manufacturer.shortName}</option>

												</c:forEach>

											</select>
											<div class="input-group-append">

												<button type="button"
													class="btn btn-outline-secondary d-flex align-items-center justify-content-center"
													data-toggle="modal" data-target="#addManufacturerModal"
													onclick="clearErrorMessage('manufacture', 'manufactureerror')"
													style="padding-top: 3px !important; height: 35px !important; background-color: white !important; border-color: #ccc !important; color: #333;">
													+</button>
											</div>




										</div>
										<small id="manufactureerror"
											style="color: red; display: none;">Please Fill
											Manufacture .</small>
									</div>

								</div>
								<div class="col-xl-1"></div>
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="itemType" class="form-label">Item Type</label> <select
											class="form-control custom-placeholder custom-width inp_krushi"
											id="itemType" name="itemType">
											<option value="" disabled selected>Select Item Type</option>
											<option value="Spray">Spray</option>
											<option value="Dripmix">Dripmix</option>
											<option value="Seeds">Seeds</option>
											<option value="Fertilizers">Fertilizers</option>
											<option value="Pesticides">Pesticides</option>
											<option value="Herbicides">Herbicides</option>
											<option value="Insecticides">Insecticides</option>
											<option value="Plant Growth Regulators">Plant Growth
												Regulators</option>
											<option value="Soil Conditioners">Soil Conditioners</option>
											<option value="Organic Manure">Organic Manure</option>
											<option value="Micro Nutrients">Micro Nutrients</option>
											<option value="Bio-fertilizers">Bio-fertilizers</option>
											<option value="Agro Chemicals">Agro Chemicals</option>
											<!-- Add more options as needed -->
										</select>
									</div>
								</div>

								<div class="col-xl-4">
									<div class="mb-3">
										<label for="packing" class="form-label">Packing</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="packing" name="packing" placeholder="100ml/1kg"
											onkeyup="clearErrorMessage('packing', 'packError')">
										<small id="packError" style="color: red; display: none;">Please
											Enter Packing.</small>
									</div>
								</div>
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="batchno" class="form-label">Batch NO</label> <input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi "
											id="batchno" name="batchNo" placeholder="Ab12345">

									</div>
								</div>
								<div class="col-xl-4">
									<div class="mb-3">
										<label for="godown" class="form-label">Storage</label> <select
											class="form-control custom-width form-select-lg inp_krushi"
											id="godown" name="godown">
											<option selected>Select Option</option>
											<option value="godown">Godown</option>
											<option value="Shop">Shop</option>
										</select>
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="godown" class="form-label">Rack No:</label>
										<div class="input-group">
											<select
												class="form-control custom-width form-select-lg inp_krushi"
												style="width: 80% !important;" id="rack" name="rackNo">
												<option selected class="initial-option inp_krushi">Select
													Option</option>
												<c:forEach var="rack" items="${racklist}">
													<option value=" ${rack.rackNo}">${rack.rackNo}</option>
												</c:forEach>
											</select>

											<div class="input-group-append">

												<button type="button"
													class="btn btn-outline-secondary d-flex align-items-center justify-content-center"
													data-toggle="modal" onclick="openRack()"
													style="padding-top: 3px !important; height: 35px !important; background-color: white !important; border-color: #ccc !important; color: #333;">
													+</button>
											</div>




										</div>
									</div>
								</div>


								<div class="col-xl-3">
									<div class="mb-3">
										<label for="openingStock" class="form-label">New Stock</label>
										<span style="color: red;">*</span> <input type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="openingStock" name="openingStock" placeholder="100"
											pattern="\d*" title="Only numbers are allowed" min="0"
											onkeyup="clearErrorMessage('openingStock', 'stockError')">
										<small id="stockError" style="color: red; display: none;">Please
											Enter New Stock.</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="expiryDate" class="form-label">Expiry Date</label>
										<span style="color: red;">*</span> <input type="date"
											class="form-control custom-width inp_krushi" id="expiryDate"
											name="expiryDate"
											onchange="clearErrorMessage('expiryDate', 'expiryDateError')">
										<small id="expiryDateError" style="color: red; display: none;">Please
											Enter Expire Date.</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="hsnCode" class="form-label">HSN Code</label> <input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="hsnCode" name="hsnCode" placeholder="ab1234"
											title="Only numbers are allowed">
									</div>
								</div>
								<hr>
								<h6>Price Details</h6>
								<hr>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="purchaseGst" class="form-label">Purchase
											Price With GST</label> <span style="color: red;">*</span><input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="purchaseGst" name="purchaseGst" placeholder="400"
											title="Only numbers are allowed"
											oninput="calculatePurchasePrice()"
											onkeyup="clearErrorMessage('purchaseGst', 'purchaseGstError')"
											onkeypress="validateNumberInput(this, 'purchaseGstError1')">
										<small id="purchaseGstError"
											style="color: red; display: none;">Please Enter Price
											With GST.</small> <small id="purchaseGstError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="gst" class="form-label">GST%</label><span
											style="color: red;">*</span> <select
											class="form-control custom-placeholder custom-width inp_krushi"
											id="gst" name="gst" onchange="calculatePurchasePrice()"
											onclick="clearErrorMessage('gst', 'gstError')">
											<option value="" disabled selected>Select GST%</option>
											<option value="5">5%</option>
											<option value="12">12%</option>
											<option value="18">18%</option>
											<option value="28">28%</option>
										</select> <small id="gstError" style="color: red; display: none;">Please
											Enter GST.</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="purchasePrice" class="form-label">Purchase
											Price</label> <span style="color: red;">*</span><input type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="purchasePrice" name="purchasePrice" placeholder="320"
											title="Only numbers are allowed"
											oninput="validateNumberInput(this, 'purchasePriceError1')">

										<small id="purchasePriceError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="mrp" class="form-label">MRP</label> <span
											style="color: red;">*</span> <input type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="mrp" name="mrp" placeholder="400"
											onkeyup="clearErrorMessage('mrp', 'mrpError')"
											title="Only numbers are allowed"
											oninput="validateNumberInput(this, 'mrpError1')"> <small
											id="mrpError" style="color: red; display: none;">Please
											Enter MRP.</small> <small id="mrpError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>

									</div>
								</div>
								<div class="col-xl-3">
									<div class="mb-3">
										<label for="cashPrice" class="form-label">Cash Price
											Retail</label><span style="color: red;">*</span> <input type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="cashPrice" name="cashPrice" placeholder="370"
											title="Only numbers are allowed"
											onkeyup="clearErrorMessage('cashPrice', 'cashPriceError')"
											oninput="validateNumberInput(this, 'cashPriceError1')">
										<small id="cashPriceError" style="color: red; display: none;">Please
											Enter Cash Price</small> <small id="cashPriceError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>

								<div class="col-xl-3">
									<div class="mb-3">
										<label for="creditPrice" class="form-label">Credit
											Price Retail</label> <span style="color: red;">*</span><input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="creditPrice" name="creditPrice" placeholder="380"
											title="Only numbers are allowed"
											onkeyup="clearErrorMessage('creditPrice', 'creditPriceError')"
											oninput="validateNumberInput(this, 'creditPriceError1')">
										<small id="creditPriceError"
											style="color: red; display: none;">Please Enter
											Credit Price </small> <small id="creditPriceError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>
								<div class="col-xl-2">
									<div class="mb-3">
										<label for="wholeSale" class="form-label">Cash Price
											Wholesale</label> <span style="color: red;">*</span><input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="wholeSale" name="wholeSale" placeholder="310"
											title="Only numbers are allowed"
											onkeyup="clearErrorMessage('wholeSale', 'wholeSaleError')"
											oninput="validateNumberInput(this, 'wholeSaleError1')">

										<small id="wholeSaleError" style="color: red; display: none;">Please
											Enter Wholesale Price</small> <small id="wholeSaleError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>

								<div class="col-xl-2">
									<div class="mb-3">
										<label for="creditWholeSale" class="form-label">Credit
											Price Wholesale</label><span style="color: red;">*</span> <input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="creditWholeSale" name="creditWholeSale" placeholder="310"
											onkeyup="clearErrorMessage('creditWholeSale', 'creditWholeSaleError')"
											oninput="validateNumberInput(this, 'creditWholeSaleError1')">

										<small id="creditWholeSaleError"
											style="color: red; display: none;">Please Enter
											Wholesale Price</small> <small id="creditWholeSaleError1"
											style="color: red; display: none;">Only numbers are
											allowed</small>
									</div>
								</div>

								<div class="col-xl-2">
									<div class="mb-3">
										<label for="barCode" class="form-label">BarCode</label> <input
											type="text"
											class="form-control custom-placeholder custom-width inp_krushi"
											id="barCode" name="barCode" placeholder="12345">
									</div>

								</div>
								<div
									class="col-xl-12 d-flex justify-content-end align-items-center">
									<div class="mb-0">
										<button class="btn btn-success btn-sm" type="submit">Submit</button>
										&nbsp; &nbsp; &nbsp; <a href="javascript:history.back()">
											<button type="button" class="btn btn-danger btn-sm">Cancel</button>
										</a>
									</div>
								</div>

							</div>
						</form>
					</div>

				</div>
			</div>
		</div>

	</div>

</div>

<div class="modal fade" id="addManufacturerModal" tabindex="-1"
	aria-labelledby="addManufacturerModalLabel" aria-hidden="true">
	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="addManufacturerModalLabel">Manufacturer
					Details</h5>
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<form id="manufacturerForm" action="/manufacture" method="post">
					<div class="row">
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="mfrNO" class="form-label">MFR No:</label><span
									style="color: red;">*</span> <input type="text"
									class="form-control inp_krushi" id="mfrNO" name="mfrNO"
									placeholder="AB1234" required> <small
									class="text-danger" id="mfrNOError" style="display: none;">MFR
									No is required.</small>
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="shortName" class="form-label">MFR Name:</label><span
									style="color: red;">*</span> <input type="text"
									class="form-control inp_krushi" id="shortName" name="shortName"
									placeholder="Syngenta" required> <small
									class="text-danger" id="shortNameError" style="display: none;">MFR
									Name is required.</small>
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="addressOne" class="form-label">Address:</label> <input
									type="text" class="form-control inp_krushi" id="addressOne"
									name="addressOne" placeholder="Hadapsar, Pune">
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="city" class="form-label">City:</label> <input
									type="text" class="form-control inp_krushi" id="city"
									name="city" placeholder="Pune">
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="pinCode" class="form-label">PinCode:</label> <input
									type="text" class="form-control inp_krushi" id="pinCode"
									name="pinCode" placeholder="413308" minlength="6" maxlength="6">
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="mobileNo" class="form-label">Mobile No:</label> <input
									type="text" class="form-control inp_krushi" id="mobileNo"
									name="mobileNo" placeholder="9123456780" minlength="10"
									maxlength="10">
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="email" class="form-label">Email:</label> <input
									type="email" class="form-control inp_krushi" id="email"
									name="email" placeholder="syngenta@gmail.com"> <small
									id="emailError" style="color: red; display: none;">Please
									Enter Valid Mail Id</small>
							</div>
						</div>
						<div class="col-xl-6">
							<div class="mb-4">
								<label for="webAddress" class="form-label">Web Address:</label>
								<input type="text" class="form-control inp_krushi"
									id="webAddress" name="webAddress"
									placeholder="http://webaddress.com">
							</div>
						</div>
					</div>
					<div class="d-flex justify-content-end">
						<button type="submit" class="btn btn-success btn-sm"
							id="saveManufacturerBtn" data-dismiss="modal">Save</button>
						<button type="button" class="btn btn-danger btn-sm ml-2"
							data-dismiss="modal">Cancel</button>
					</div>
				</form>
			</div>
		</div>
	</div>
</div>




<script>
$(document).ready(function() {
    $('#saveManufacturerBtn').on('click', function(e) {
        e.preventDefault();
        
        var form = $('#manufacturerForm');
        var isFormValid = true;

        
        form.find('.form-control').removeClass('is-invalid');
        $('#mfrNOError, #shortNameError').hide();

        
        if (!$('#mfrNO').val()) {
            isFormValid = false;
            $('#mfrNO').addClass('is-invalid'); 
            $('#mfrNOError').show(); 
        }
        if (!$('#shortName').val()) {
            isFormValid = false;
            $('#shortName').addClass('is-invalid'); 
            $('#shortNameError').show(); 
        }

        if (isFormValid) {
            $.ajax({
                type: form.attr('method'),
                url: form.attr('action'),
                data: form.serialize(),
                success: function(response) {
                    console.log('AJAX Success:', response);
                    
                   
                    if (typeof response === "string" && response.includes("already exists")) {
                        alert(response); 
                    } else if (response.id && response.shortName) {
                        var newManufacturerId = response.id;
                        var newManufacturerName = response.shortName;

                        $('#manufacture').append(
                            '<option value="' + newManufacturerId + '">' + newManufacturerName + '</option>'
                        );
                        $('#manufacture').val(newManufacturerId);
                        
                        $('#addManufacturerModal').modal('hide'); 
                        form[0].reset();
                    } else {
                        alert('Invalid response data');
                    }
                },
                error: function(xhr, status, error) {
                    console.error('AJAX Error:', xhr.responseText);
                    alert('An error occurred: ' + xhr.responseText);
                }
            });
        } else {
            console.log('Form not submitted. Please fill in all required fields.');
        }
    });
});


var emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
document.getElementById("emailError").style.display = "none";
$("#email").on("blur", function () {
    var email = $(this).val();

    if (email === "") {
        $("#emailError").css("display", "none");
    } else if (emailRegex.test(email)) {
        $("#emailError").css("display", "none");
    } else {
        $("#emailError").css("display", "block");
    }
});
</script>



<script>
function calculatePurchasePrice() {
    
    const purchaseGst = parseFloat(document.getElementById("purchaseGst").value) || 0;
    const gstValue = parseFloat(document.getElementById("gst").value) || 0;

   
    if (purchaseGst && gstValue) {
        const basePrice = purchaseGst / (1 + (gstValue / 100));
        document.getElementById("purchasePrice").value = basePrice.toFixed(2);
    } else {
        document.getElementById("purchasePrice").value = ""; 
    }
}
</script>
<!-- jQuery (latest version) -->
<script>
    function openRack() {
       
        window.location.href = '/addForm';
    }
</script>




<!--   /*  start Validation ***   */ -->

<script type="text/javascript">
function validateForm() {
    let isValid = true;

   
    const supName = document.getElementById('productname').value.trim();
    if (!supName) {
        document.getElementById('proError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('proError').style.display = 'none';
    }

   
  

    const mob = document.getElementById('openingStock').value.trim();
    if (!mob) {
        document.getElementById('stockError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('stockError').style.display = 'none';
    }

    const mrp = document.getElementById('mrp').value.trim();
    if (!mrp) {
        document.getElementById('mrpError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('mrpError').style.display = 'none';
    }
    
    const pack = document.getElementById('packing').value.trim();
    if (!pack) {
        document.getElementById('packError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('packError').style.display = 'none';
    }
    
    const manufacture = document.getElementById('manufacture').value.trim();
    if (!manufacture) {
        document.getElementById('manufactureerror').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('manufactureerror').style.display = 'none';
    }

    const exper = document.getElementById('expiryDate').value.trim();
    if (!exper) {
        document.getElementById('expiryDateError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('expiryDateError').style.display = 'none';
    }
    
    const priseGst = document.getElementById('purchaseGst').value.trim();
    if (!priseGst) {
        document.getElementById('purchaseGstError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('purchaseGstError').style.display = 'none';
    }
    const gst = document.getElementById('gst').value.trim();
    if (!gst) {
        document.getElementById('gstError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('gstError').style.display = 'none';
    }
   /*  const prcPrz = document.getElementById('purchasePrice').value.trim();
    if (!prcPrz) {
        document.getElementById('purchasePriceError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('purchasePriceError').style.display = 'none';
    } */
  
    const cashPrze = document.getElementById('cashPrice').value.trim();
    if (!cashPrze) {
        document.getElementById('cashPriceError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('cashPriceError').style.display = 'none';
    }
    const credPrzi = document.getElementById('creditPrice').value.trim();
    if (!credPrzi) {
        document.getElementById('creditPriceError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('creditPriceError').style.display = 'none';
    }
    
    const wholeSal = document.getElementById('wholeSale').value.trim();
    if (!wholeSal) {
        document.getElementById('wholeSaleError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('wholeSaleError').style.display = 'none';
    }
    const credWholeSal = document.getElementById('creditWholeSale').value.trim();
    if (!credWholeSal) {
        document.getElementById('creditWholeSaleError').style.display = 'block';
        isValid = false;
    } else {
        document.getElementById('creditWholeSaleError').style.display = 'none';
    }
    return isValid;
}

// Attach event listener to the Submit button
document.getElementById('myForm').addEventListener('submit', function(event) {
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
<script type="text/javascript">
function validateNumberInput(inputElement, errorId) {
    const errorMessage = document.getElementById(errorId);

    // Regular expression for numbers only
    const regex = /^[0-9]*$/;

    if (!regex.test(inputElement.value)) {
        errorMessage.style.display = 'block';
    } else {
        errorMessage.style.display = 'none';
    }
}

</script>


