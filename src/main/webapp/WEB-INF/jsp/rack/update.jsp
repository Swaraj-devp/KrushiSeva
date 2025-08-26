<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />
<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/css/custom.css" rel="stylesheet">

<style>
    body {
        background-color: rgba(242, 246, 249, 1) !important;
        font-size: .813rem !important;
    }

    .main-content {
        width: 50%;
        margin: 0 auto;
    }

    .error-message {
        color: red;
        display: none;
    }
</style>

<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header">
                        <div class="card-title">Update Rack</div>
                    </div>
                    <div class="card-body">
                    <jsp:include page="../successMessage/message.jsp"/>
                        <!-- Form Container -->
                        <form action="/addForm/update" method="post" id="addrackForm" class="form-container needs-validation" onsubmit="return validateForm()">
                            <div class="form-group row align-items-center justify-content-center">
                                <!-- Rack Name Label -->
                                <label for="rackname" class="col-form-label col-auto">Rack Name: </label>

                                <!-- Input Field -->
                                <div class="col-auto">
                                    <input type="hidden" class="form-control inp_krushi" id="id" name="id" value="${rack.id}">
                                        <input type="text" class="form-control inp_krushi" id="rackNo" name="rackNo" value="${rack.rackNo}" pattern="[A-Za-z\s0-9]+" 
                                    onkeyup="clearErrorMessage('rackname', 'racError')" required >
                                    <small id="racError" class="error-message">Please enter Rack Name.</small>
                                </div>

                                <!-- Submit Button -->
                                <div class="col-auto">
                                    <button class="btn btn-success btn-sm mx-2" type="submit">Submit</button>
                                    <a href="javascript:history.back()">
                                        <button type="button" class="btn btn-danger btn-sm mx-2">Cancel</button>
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

<script type="text/javascript">
    function validateForm() {
        const rackName = document.getElementById('rackname').value.trim();
        let isValid = true;

        if (!rackName) {
            document.getElementById('racError').style.display = 'block';  // Show error message
            isValid = false;  // Prevent form submission
        } else {
            document.getElementById('racError').style.display = 'none';  // Hide error message
        }
        return isValid;  // Submit form only if valid
    }
    function clearErrorMessage(inputId, errorId) {
        const inputField = document.getElementById(inputId).value.trim();
        if (inputField) {
            document.getElementById(errorId).style.display = 'none';  // Hide error when user types
        }
    }
</script>