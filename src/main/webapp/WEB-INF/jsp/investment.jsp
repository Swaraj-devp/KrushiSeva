<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="./modules/header.jsp" />
<style>

 
    body{
	background-color: rgba(242, 246, 249, 1) !important;
	font-size: 13.008px !important;
}
    .col-xl-3 {
        margin-left: 200px !important;
    }
    *{
    color:red;
    }
   
</style>
<div class="main-content app-content">
    <div class="container my-3">
        <!-- Search form -->
        <form action="${pageContext.request.contextPath}/investments" method="get">
            <div class="row mb-3">
                <div class="col col-md-3">
                    <label for="startDate" class="form-label">Start Date:</label>
                   <span style="color: red;">*</span>
                    <input type="date" id="startDate" name="startDate" class="form-control inp_krushi"
                        required value="${startDate != null ? startDate : ''}">
                </div>
                <div class="col col-md-3">
                    <label for="endDate" class="form-label">End Date:</label>
                   <span style="color: red;">*</span>
                    <input type="date" id="endDate" name="endDate" class="form-control inp_krushi"
                        required value="${endDate != null ? endDate : ''}">
                </div>
                <div class="col col-md-3">
                    <label for="period" class="form-label">Period:</label>
                    <select id="period" name="period" class="form-control inp_krushi">
                        <option value="monthly" ${period eq 'monthly' ? 'selected' : ''}>Monthly</option>
                        <option value="quarterly" ${period eq 'quarterly' ? 'selected' : ''}>Quarterly</option>
                        <option value="yearly" ${period eq 'yearly' ? 'selected' : ''}>Yearly</option>
                    </select>
                </div>
                <div class="col align-self-end">
                    <button type="submit" class="btn btn-success btn-sm">Get Total</button>
                </div>
            </div>
        </form>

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
