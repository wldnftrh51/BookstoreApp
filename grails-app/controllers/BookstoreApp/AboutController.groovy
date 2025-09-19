package BookstoreApp

import grails.gorm.transactions.Transactional


class AboutController {

    def index() {
        redirect(action: 'home')
    }

    @Transactional(readOnly = true)
    def home() {
        def latestBooks = Book.list(sort: "id", order: "desc", max: 5)
        render(view: '/index', model: [latestBooks: latestBooks])
    }

    @Transactional(readOnly = true)
    def about() {
        // Query: Mengambil daftar author beserta menghitung jumlah buku per author
        def authors = Book.createCriteria().list {
            projections {
                groupProperty("author") // Data author
                count("id", "totalBooks")
            }
        }
        // Hasil: [[authorName, totalBooks], ...]
        render(view: 'index', model: [authors: authors])
    }

}