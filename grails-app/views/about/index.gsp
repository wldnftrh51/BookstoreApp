<meta name="layout" content="main"/>
<title>About Authors</title>

<h1 class="mb-3">About Authors</h1>

<p class="text-muted">Berikut daftar penulis dan jumlah buku yang mereka tulis:</p>

<table class="table table-striped table-bordered">
    <thead style="background-color: #343a40; !important; color: white !important;">
    <tr>
        <th>Author</th>
        <th>Total Books</th>
    </tr>
    </thead>
    <tbody>
    <g:each in="${authors}" var="a">
        <tr>
            <td>${a[0]}</td>
            <td>${a[1]}</td>
        </tr>
    </g:each>
    </tbody>
</table>
