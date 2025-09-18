package BookstoreApp

import grails.testing.web.controllers.ControllerUnitTest
import spock.lang.Specification

class PagesControllerSpec extends Specification implements ControllerUnitTest<PagesController> {

     void "test index action"() {
        when:
        controller.index()

        then:
        status == 200

     }
}
