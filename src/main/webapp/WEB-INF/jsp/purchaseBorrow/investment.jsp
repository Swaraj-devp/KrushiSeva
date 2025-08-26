<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.0.7/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<jsp:include page="../modules/header.jsp" />
<style>
    .col-xl-3 {
        margin-left: 200px !important;
    }
    .btn-group {
        margin-bottom: 20px;
       
    }
   /*  .btn {
        background-color: lightblue; /* Default light blue for inactive buttons */
        color: black; /* Text color for inactive buttons */
       
    }

    .active {
        background-color: darkblue !important; /* Dark blue for the active button */
        color: white !important; /* White text for the active button */
    } */
    .bb{
   border: 4px ; /* 4px solid border with a green color (can change as needed) */
    border-radius: 5px;
    }
    
     
    body{
	background-color: rgba(242, 246, 249, 1) !important;
	font-size: 13.008px !important;
}
</style>

<div class="main-content app-content">
    <div class="container my-3">
        <jsp:include page="../successMessage/message.jsp"/>
        <!-- Period Buttons -->
        <div class="btn-group" role="group" aria-label="Investment Period">
            <a href="${pageContext.request.contextPath}/investments?period=monthly" 
               class="btn btn-outline-success  bb" 
               data-period="monthly">This Month</a>&nbsp;&nbsp;&nbsp;
            <a href="${pageContext.request.contextPath}/investments?period=3monthly" 
               class="btn btn-outline-success bb" 
               data-period="3monthly">Last 3 Months</a>&nbsp;&nbsp;&nbsp;
            <a href="${pageContext.request.contextPath}/investments?period=6monthly" 
               class="btn btn-outline-success bb" 
               data-period="6monthly">Last 6 Months</a>&nbsp;&nbsp;&nbsp;
            <a href="${pageContext.request.contextPath}/investments?period=yearly" 
               class="btn btn-outline-success bb" 
               data-period="yearly">This Year</a>
        </div>

        <!-- Conditionally display the results -->
        <c:if test="${total != null}">
            <div class="card custom-card shadow-sm">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0">Investment Total (${period})</h5>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped mb-0">
                            <thead class="table-dark">
                                <tr>
                                    <th>Total Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>${total}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </c:if>
    </div>
</div>

<script>
function setActivePeriodButton() {
    // Get the current period from the URL query string
    const urlParams = new URLSearchParams(window.location.search);
    const period = urlParams.get('period');
    
    // Get all buttons in the group
    const buttons = document.querySelectorAll('.btn-group a');
    
    // Loop through each button
    buttons.forEach(button => {
        // Reset all buttons to their inactive styles
        button.classList.remove('active'); // Remove 'active' class
        button.style.backgroundColor = 'lightblue'; // Reset background color
        button.style.color = 'black'; // Reset text color

        // If the button's data-period matches the current period, make it active
        if (button.getAttribute('data-period') === period) {
            button.classList.add('active'); // Add the 'active' class
            button.style.backgroundColor = 'darkblue'; // Set dark blue background
            button.style.color = 'white'; // Set text color to white
        }
    });
}

// Run the function when the page loads
document.addEventListener('DOMContentLoaded', setActivePeriodButton);
</script>
