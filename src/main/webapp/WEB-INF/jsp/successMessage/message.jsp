<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<style>
    .SuccessErrorMessages {
        font-size: 15px;
        display: inline-block;
        color: #ffffff;
        padding: 15px 20px;
        border-radius: 5px;
        margin-bottom: 20px;
    }

    .SuccessErrorMessageBody {
        position: fixed;
        top: 10vh;
        right: 10vh;
        z-index: 1000;
        max-width: 300px;
        width: 100%;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    }

    .alert {
        position: relative;
        padding-right: 20px;
        background-color: #4caf50;
        color: white;
        border: 1px solid #4caf50;
        padding: 15px 20px;
        border-radius: 5px;
    }

    .close {
        position: absolute;
        top: 50%;
        right: 15px;
        transform: translateY(-50%);
        font-size: 0.75rem;
        cursor: pointer;
        color: white;
        font-weight: bold;
        border: none;
        background: none;
    }
    
    #successAlert{
    width:100%;
    }
    .alert-dismissible .close{
    top:15px !important;
    }
</style>

<!-- Bootstrap and jQuery CDN -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

<div id="MessageBody" class="SuccessErrorMessageBody">
    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div id="successAlert" class="alert alert-success alert-dismissible fade show SuccessErrorMessages" role="alert">
            ${successMessage}
            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
        </div>
        <c:remove var="successMessage"/> <!-- Clear successMessage -->
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div id="errorAlert" class="alert alert-danger alert-dismissible fade show SuccessErrorMessages" role="alert">
            ${errorMessage}
            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
        </div>
        <c:remove var="errorMessage"/> <!-- Clear errorMessage -->
    </c:if>
</div>

<script type="text/javascript">
    // Set timeout for the alerts to disappear after 5 seconds
    setTimeout(function() {
        $('#successAlert').alert('close');
    }, 5000); // 5 seconds

    setTimeout(function() {
        $('#errorAlert').alert('close');
    }, 5000); // 5 seconds

    // Manual close on clicking the close button
    $(document).on('click', '.close', function() {
        $(this).closest('.alert').alert('close');
    });
</script>
