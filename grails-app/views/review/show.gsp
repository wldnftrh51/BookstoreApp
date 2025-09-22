<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Review Details</title>
</head>
<body>
<div class="container mt-4">
    <h1 class="mb-3">Review Details</h1>

    <dl class="row">
        <dt class="col-sm-3">Book</dt>
        <dd class="col-sm-9">${review.book?.title}</dd>

        <dt class="col-sm-3">Reviewer</dt>
        <dd class="col-sm-9">${review.reviewerName}</dd>

        <dt class="col-sm-3">Rating</dt>
        <dd class="col-sm-9">${review.rating}</dd>

        <dt class="col-sm-3">Comment</dt>
        <dd class="col-sm-9">${review.comment}</dd>
    </dl>

    <g:link class="btn btn-secondary" action="index">Back to List</g:link>
</div>
</body>
</html>
