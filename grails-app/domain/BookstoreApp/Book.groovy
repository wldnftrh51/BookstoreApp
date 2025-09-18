package BookstoreApp

class Book {

    String title
    String author
    Date publicationDate

    static constraints = {
        title blank: false
        author blank: false
        publicationDate nullable: true
    }
}