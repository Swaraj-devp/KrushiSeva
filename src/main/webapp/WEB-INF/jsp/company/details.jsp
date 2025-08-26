<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<jsp:include page="../modules/header.jsp" />
<link href="<c:url value='/resources/assets/css/custom.css'/>" rel="stylesheet">
<!-- <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"> -->
<link href="<c:url value="/resources/assets/css/jquery.dataTables.min.css"/>"
	rel="stylesheet">
	<link href="<c:url value="/resources/assets/css/all.min.css"/>"
	rel="stylesheet">
<!-- Start::app-content -->
<div class="main-content app-content">
    <div class="container-fluid my-5">
        <!-- Start:: row-1 -->
        <div class="row">
            <div class="col-xl-12">
                <div class="card custom-card">
                    <div class="card-header justify-content-between">
                        <div class="card-title">Company Details</div>
                    </div>
                    <div class="card-body">
                     <jsp:include page="../successMessage/message.jsp"/>
                        <!-- Part 1: Profile Section -->
                        <div class="profile">
                            <h5><i class="ri-building-line side-menu__icon"></i>
 </h5>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <b><label class="font-weight">Company Name:</label> </b>
                                    <span>${companydtls.company_Name}</span>
                                    <br>
                                    <b><label class="font-weight">Contact Number:</label> </b>
                                    <span>${companydtls.telephone_No}</span>
                                </div>
                               
                            </div>
                        </div>

                        <hr>
                        <!-- Part 2: Company Details Section -->
                        <div class="company-details">
                            <h6>Company Details</h6>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">Address:</label>
                                    <span>${companydtls.address}</span>
                                </div>
                                <div class="col-md-6">
                                    <label class="font-weight">City:</label>
                                    <span>${companydtls.city}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">State:</label>
                                    <span>${companydtls.state}</span>
                                </div>
                                <div class="col-md-6">
                                    <label class="font-weight">Pincode:</label>
                                    <span>${companydtls.pincode}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">Email:</label>
                                    <span>${companydtls.email}</span>
                                </div>
                                <div class="col-md-6">
                                    <label class="font-weight">Website:</label>
                                    <span>${companydtls.web_Address}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">GST Number:</label>
                                    <span>${companydtls.gstNo}</span>
                                </div>
                                <div class="col-md-6">
                                    <label class="font-weight">BST Number:</label>
                                    <span>${companydtls.bstNo}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">CST Number:</label>
                                    <span>${companydtls.cstNo}</span>
                                </div>
                                <div class="col-md-6">
                                    <label class="font-weight">Licenses:</label>
                                    <span>${companydtls.licsNo1}, ${companydtls.licsNo2}, ${companydtls.licsNo3}, ${companydtls.licsNo4}, ${companydtls.licsNo5}</span>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="font-weight">Call for Services:</label>
                                    <span>${companydtls.callForServices}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <a href="/companies/all"><button type="button" style="margin: -17px 16px 21px 17px;" class="btn btn-danger btn">Back</button></a>
                    <div class="card-footer d-none border-top-0"></div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- End::app-content -->

<jsp:include page="../modules/footer.jsp" />
