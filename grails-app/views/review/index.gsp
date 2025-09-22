<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Review List</title>
</head>
<body>
<div class="container mt-4">
    <h1 class="mb-3">Reviews</h1>

    <a class="btn btn-primary mb-3" href="${createLink(controller: 'review', action: 'create')}">Add New Review</a>

    <g:if test="${flash.message}">
        <div class="alert alert-success">${flash.message}</div>
    </g:if>

    <table class="table table-striped table-bordered">
        <thead class="table-dark">
        <tr>
            <th>Book Title</th>
            <th>Reviewer</th>
            <th>Rating</th>
            <th>Comment</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <g:each in="${reviewList}" var="review">
            <tr>
                <td>${review.book?.title}</td>
                <td>${review.reviewerName}</td>
                <td>${review.rating}</td>
                <td>${review.comment}</td>
                <td>
                    <g:link class="btn btn-sm btn-info" action="show" id="${review.id}">View</g:link>
                    <g:link class="btn btn-sm btn-warning" action="edit" id="${review.id}">Edit</g:link>
                    <g:form action="delete" method="POST" style="display:inline">
                        <g:hiddenField name="id" value="${review.id}" />
                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure?')">Delete</button>
                    </g:form>
                </td>
            </tr>
        </g:each>
