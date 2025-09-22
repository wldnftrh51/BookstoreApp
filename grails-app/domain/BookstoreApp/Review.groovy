package BookstoreApp

class Review {

    Book book
    String reviewerName
    String comment
    Integer rating

    Date dateCreated
    Date lastUpdated

    static constraints = {
        reviewerName blank: false
        comment nullable: true
        rating min: 1 ,max: 5
    }
}