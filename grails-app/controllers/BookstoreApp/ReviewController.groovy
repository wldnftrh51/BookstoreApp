package BookstoreApp

import grails.validation.ValidationException
import static org.springframework.http.HttpStatus.*

class ReviewController {

    static allowedMethods = [save: "POST", update: "PUT", delete: "DELETE"]

    def index(Integer max) {
        params.max = Math.min(max ?: 10, 100)
        respond Review.list(params), model:[reviewCount: Review.count()]
    }

    def show(Long id) {
        respond Review.get(id)
    }

    def create() {
        respond new Review(params)
    }

    def save(Review review) {
        if (review == null) {
            notFound()
            return
        }

        try {
            review.save(flush: true)
        } catch (ValidationException e) {
            respond review.errors, view:'create'
            return
        }

        flash.message = "Review created: ${review.id}"
        redirect action: "index", id: review.id
    }

    def edit(Long id) {
        respond Review.get(id)
    }

    def update(Review review) {
        if (review == null) {
            notFound()
            return
        }

        try {
            review.save(flush: true)
        } catch (ValidationException e) {
            respond review.errors, view:'edit'
            return
        }

        flash.message = "Review updated: ${review.id}"
        redirect action: "show", id: review.id
    }

    def delete(Long id) {
        def review = Review.get(id)
        if (!review) {
            notFound()
            return
        }

        review.delete(flush: true)
        flash.message = "Review deleted: ${id}"
        redirect action: "index"
    }

    protected void notFound() {
        flash.message = "Review not found with id ${params.id}"
        redirect action: "index"
    }
}
