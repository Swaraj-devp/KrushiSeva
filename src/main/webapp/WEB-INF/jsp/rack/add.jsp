<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<link href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>" rel="stylesheet">
<link href="<c:url value="/resources/assets/css/all.min.css"/>" rel="stylesheet">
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
                        <div class="card-title">Add new Rack</div>
                    </div>
                    <div class="card-body">
                        <jsp:include page="../successMessage/message.jsp"/>
                        
                        <!-- Form Container -->
                        <form action="/addForm" method="post" id="addrackForm" class="form-container needs-validation" onsubmit="return validateForm()">
                            <div class="form-group row align-items-center justify-content-center">
                                
                                <!-- Rack Name Label -->
                                <label for="rackname" class="col-form-label col-auto">Rack Name: </label>

                                <!-- Input Field -->
                                <div class="col-auto">
                                    <input type="text" class="form-control custom-width inp_krushi" id="rackname" 
                                    name="rackNo" placeholder="RackOne" pattern="[A-Za-z\s0-9]+" 
                                    onkeyup="clearErrorMessage('rackname', 'racError')" >
                                    <small id="racError" class="error-message">Please enter a valid Rack Name (Alphanumeric and spaces only).</small>
                                </div>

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
        const rackNamePattern = /^[A-Za-z0-9\s]+$/;
        let isValid = true;

        if (!rackName) {
            document.getElementById('racError').textContent = 'Rack Name is required.';
            document.getElementById('racError').style.display = 'block';
            isValid = false;
        } else if (!rackNamePattern.test(rackName)) {
            document.getElementById('racError').textContent = 'Rack Name must be alphanumeric and can contain spaces.';
            document.getElementById('racError').style.display = 'block';
            isValid = false;
        } else {
            document.getElementById('racError').style.display = 'none';
        }

        return isValid;
    }

    function clearErrorMessage(inputId, errorId) {
        const inputField = document.getElementById(inputId).value.trim();
        if (inputField) {
            document.getElementById(errorId).style.display = 'none';
        }
    }
</script>
