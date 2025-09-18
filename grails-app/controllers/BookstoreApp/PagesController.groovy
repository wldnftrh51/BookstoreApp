package BookstoreApp


class PagesController {

    def index() {
        redirect(action: 'about')
    }

    def about() {
    }
}