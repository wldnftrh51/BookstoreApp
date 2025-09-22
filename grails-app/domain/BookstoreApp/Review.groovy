package BookstoreApp

class Review {

    String reviewer
    String comment
    Integer rating // 1..5
    Date reviewDate = new Date()

    static belongsTo = [book: Book]

    static constraints = {
        reviewer blank: false
        comment nullable: true, maxSize: 1000
        rating range: 1..5
    }

    String toString() {
        "${reviewer} (${rating}/5)"
    }
}
