package BookstoreApp

import grails.gorm.transactions.Transactional


class PagesController {

    def index() {
        redirect(action: 'about')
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
        [authors: authors]
    }


}