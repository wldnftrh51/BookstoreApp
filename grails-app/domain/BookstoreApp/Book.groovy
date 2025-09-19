package BookstoreApp

class Book {

    String title
    String author
    Integer pages
    Date publicationDate
    Integer pages

    static constraints = {
        title blank: false
        author blank: false
        publicationDate nullable: true
    }
}