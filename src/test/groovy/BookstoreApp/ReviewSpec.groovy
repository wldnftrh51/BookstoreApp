package BookstoreApp

import grails.testing.gorm.DomainUnitTest
import spock.lang.Specification

class ReviewSpec extends Specification implements DomainUnitTest<Review> {

     void "test domain constraints"() {
        when:
        Review domain = new Review()
        //TODO: Set domain props here

        then:
        domain.validate()
     }
}
