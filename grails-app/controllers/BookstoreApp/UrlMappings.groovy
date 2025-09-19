package BookstoreApp

class UrlMappings {
    static mappings = {
        "/$controller/$action?/$id?(.$format)?"{
            constraints {
                // apply constraints here
            }
        }

//        "/"(view:"/index")
        "/"(controller: "pages", action: "about")
        "500"(view:'/error')
        "404"(view:'/notFound')

    }
}
