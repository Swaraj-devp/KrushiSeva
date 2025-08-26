<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />

<!-- Include DataTables CSS -->
<link href="<c:url value='/resources/assets/css/all.min.css'/>" rel="stylesheet">
<link href="<c:url value='/resources/assets/css/jquery.dataTables.min.css'/>" rel="stylesheet">

<!-- Content Section -->
<div class="main-content app-content">
    <div class="my-4 mx-2">
        <div class="row">
            <div class="col-xl-12 m-25">
                <div class="card custom-card shadow-sm" style="padding:10px">
                    <jsp:include page="../successMessage/message.jsp" />
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Customer History List</h5>
                    </div>
                    <div class="card-body p-0" >
                        <div class="table-responsive">
                            <table id="customerHistoryTable" class="table table-bordered table-striped mb-0">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Customer Name</th>
                                        <th>Associated Dates</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="entry" items="${customerHistoryList}">
                                        <tr>
                                            <td>${entry.key}</td>
                                            <td>
                                                <c:forEach var="date" items="${entry.value}">
                                                    <a href="/customerHistory/bills/${entry.key}/${date}" class=" btn-link">${date}</a>
                                                    <c:if test="${not empty date}">, </c:if>
                                                </c:forEach>
                                            </td>
                                        </tr>
                                    </c:forEach>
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

<!-- DataTables Initialization -->
<script src="<c:url value='/resources/assets/jquery-3.7.0.min.js'/>"></script>
<script src="<c:url value='/resources/assets/jquery.dataTables.min.js'/>"></script>
<script>
    $(document).ready(function() {
        var table = $('#customerHistoryTable').DataTable({
            "paging": true,
            "ordering": true,
            "info": true,
            "searching": true,
            "lengthChange": false,
            "language": {
                "search": "",
            }
        });

        // Custom search box styling
        $('#customerHistoryTable_filter input').addClass('form-control');
        $('#customerHistoryTable_filter input').attr('placeholder', 'Search customers...');
    });
</script>
