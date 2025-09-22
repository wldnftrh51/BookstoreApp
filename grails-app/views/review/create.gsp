<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Add Review</title>
</head>
<body>
<div class="container mt-4">
    <h1 class="mb-3">Add New Review</h1>

    <g:form controller="review" action="save">
        <div class="mb-3">
            <label for="bookTitle" class="form-label">Book Title</label>
            <g:select name="book.id" from="${Book.list()}" optionKey="id" optionValue="title" class="form-select"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Reviewer Name</label>
            <g:textField name="reviewerName" value="${review?.reviewerName}" class="form-control"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Rating (1–5)</label>
            <g:select name="rating" from="[1,2,3,4,5]" value="${review?.rating}" class="form-select"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Comment</label>
            <g:textArea name="comment" value="${review?.comment}" class="form-control"/>
        </div>

        <button type="submit" class="btn btn-success">Save</button>
        <g:link class="btn btn-secondary" action="index">Cancel</g:link>
    </g:form>
</div>
</body>
</html>
