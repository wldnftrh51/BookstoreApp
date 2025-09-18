<!-- grails-app/views/pages/about.gsp -->

<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>About Our Bookstore</title>
</head>
<body>

<!-- grails-app/views/layouts/main.gsp -->
...
<div class="nav" role="navigation">
    <ul>
        <li><a class="home" href="${createLink(uri: '/')}">Home</a></li>
        <li><g:link class="list" controller="book" action="index">Book List</g:link></li>
        <!-- Add this link -->
        <li><g:link controller="pages" action="about">About Us</g:link></li>
    </ul>
</div>
...

<div id="about-us" class="content">
    <h1>About Our Bookstore</h1>
    <p>
        Welcome to our digital bookstore! We're a small, independent online shop dedicated to bringing you the best reads. Our collection is managed
        with a simple, yet powerful Grails application, showcasing the framework's ease of use and rapid development capabilities.
    </p>
    <p>
        This page demonstrates how to create and link to a custom page in a Grails application. The link to this page is defined in our main navigation, and the content is rendered through a dedicated controller action.
    </p>
</div>

</body>
</html>