package BookstoreApp

import grails.testing.web.controllers.ControllerUnitTest
import spock.lang.Specification

class AboutControllerSpec extends Specification implements ControllerUnitTest<AboutController> {

     void "test index action"() {
        when:
        controller.index()

        then:
        status == 200

     }
}
