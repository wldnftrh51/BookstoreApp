package BookstoreApp

class Book {

    String title
    String author
    Date publicationDate
    Integer pages

    static constraints = {
        title blank: false
        author blank: false
        publicationDate nullable: true
    }
}