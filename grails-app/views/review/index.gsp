<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main" />
    <g:set var="entityName" value="${message(code: 'book.label', default: 'Book')}" />
    <title><g:message code="default.list.label" args="[entityName]" /></title>
</head>
<body>
<div id="content" role="main">
    <div class="container">
        <section class="row mb-3">
            <a href="#list-book" class="skip" tabindex="-1"><g:message code="default.link.skip.label" default="Skip to content&hellip;"/></a>
            <div class="nav" role="navigation">
                <ul>
                    <li><g:link class="create" action="create"><g:message code="default.new.label" args="[entityName]" /></g:link></li>
                </ul>
            </div>
        </section>

        <!-- ✅ Filter by Author -->
        <section class="row mb-4">
            <form action="${createLink(controller:'book', action:'index')}" method="get" class="d-flex">
                <select name="author" class="form-select me-2" style="width:auto;">
                    <option value="">-- All Authors --</option>
                    <g:each in="${authors}" var="a">
                        <option value="${a}" ${params.author == a ? 'selected' : ''}>${a}</option>
                    </g:each>
                </select>
                <button type="submit" class="btn btn-secondary">Filter</button>
            </form>
        </section>

        <section class="row">
            <div id="list-book" class="col-12 content scaffold-list" role="main">
                <h1><g:message code="book.list.label"/></h1>
                <g:if test="${flash.message}">
                    <div class="message" role="status">${flash.message}</div>
                </g:if>

            <!-- Scaffold Table -->
                <f:table collection="${bookList}" />

            <!-- Pagination -->
                <g:if test="${bookCount > params.int('max')}">
                    <div class="pagination">
                        <g:paginate total="${bookCount ?: 0}" />
                    </div>
                </g:if>
            </div>
        </section>
    </div>
</div>
</body>
</html>
