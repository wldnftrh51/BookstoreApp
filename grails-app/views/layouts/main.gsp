<!doctype html>
<html lang="en" class="no-js">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <title>
    <g:layoutTitle default="Bookstore"/>
    </title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>

    <asset:stylesheet src="application.css"/>

    <!-- ✅ Bootstrap CSS -->
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <g:layoutHead/>
</head>

<body>

<!-- ✅ Navbar Bootstrap -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="/">📚 Bookstore</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <g:link class="nav-link active" controller="about" action="home">Home</g:link>
                </li>
                <li class="nav-item">
                    <g:link class="nav-link active" controller="about" action="about">About</g:link>
                </li>
                <li class="nav-item">
                    <g:link class="nav-link" controller="book" action="index">Books</g:link>
                </li>
                <li class="nav-item">
                    <g:link class="nav-link" controller="review" action="index">Reviews</g:link>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ✅ Konten halaman -->
<div class="container mt-4">
    <g:layoutBody/>
</div>

<asset:javascript src="application.js"/>

<!-- ✅ Bootstrap JS -->
<script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>
</body>
</html>
