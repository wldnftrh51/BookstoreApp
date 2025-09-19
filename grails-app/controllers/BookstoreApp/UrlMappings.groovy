package BookstoreApp

class UrlMappings {
    static mappings = {
        "/$controller/$action?/$id?(.$format)?"{
            constraints {
                // apply constraints here
            }
        }


//        "/"(view:"/index")
        "/"(controller: "about", action: "home")
        "/about"(view: "index")
        "/books"(controller: "book", action: "index")
        "/books/search"(controller: "book", action: "search")
        "/books/filter"(controller: "book", action: "filterByAuthor")
//        "/"(controller: "pages", action: "about")
        "500"(view:'/error')
        "404"(view:'/notFound')

    }
}
