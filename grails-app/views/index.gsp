<meta name="layout" content="main"/>
<h1 class="mb-4">📚 Welcome to Bookstore</h1>

<!-- Search Books -->
<h2>Search Books</h2>
<form action="${createLink(controller:'book', action:'search')}" method="get" class="mb-4">
    <div class="input-group">
        <input type="text" name="q" class="form-control" placeholder="Search by title or author">
        <button class="btn btn-primary" type="submit">Search</button>
    </div>
</form>
