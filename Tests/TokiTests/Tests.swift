import AEXML
import Testing
import Toki
import WSDL2SwiftPM

extension TempConvert: WSDLServiceStubbable {}
extension WSDLService {
    public func soapRequest<R: XSDType>(_ response: R, _ tns: String) -> AEXMLDocument {
        return response.soapRequest(tns)
    }
}

struct TempConvertTests {
    let service = TempConvert(endpoint: "http://localhost/")

    @Test("C to F")
    func testCelsiusToFahrenheit() async throws {
        let stub = Toki.stub(
            service,
            TempConvert_CelsiusToFahrenheit.self,
            TempConvert_CelsiusToFahrenheitResponse(CelsiusToFahrenheitResult: "999")
        )
        defer {
            Toki.removeStub(stub)
        }

        let future = service.request(TempConvert_CelsiusToFahrenheit(Celsius: "30"))

        let result = try await future.get()

        #expect(result.CelsiusToFahrenheitResult == "999")
    }

    @Test("F to C")
    func testFahrenheitToCelsius() async throws {
        let stub = Toki.stub(
            service,
            TempConvert_FahrenheitToCelsius.self,
            TempConvert_FahrenheitToCelsiusResponse(FahrenheitToCelsiusResult: "1234")
        )
        defer {
            Toki.removeStub(stub)
        }

        let future = service.request(TempConvert_FahrenheitToCelsius(Fahrenheit: "80"))

        let result = try await future.get()

        #expect(result.FahrenheitToCelsiusResult == "1234")
    }

    @Test("request matcher in MainActor")
    @MainActor
    func testRequestMatcherInMainActor() async throws {
        let service = TempConvert(endpoint: "http://main-actor.localhost/")
        var matched = false
        let stub = Toki.stub(
            service,
            requestMatcher: { (request: TempConvert_CelsiusToFahrenheit) in
                matched = request.Celsius == "30"
                return matched
            },
            TempConvert_CelsiusToFahrenheitResponse(CelsiusToFahrenheitResult: "999"),
            requestDataModifier: { $0 }
        )
        defer {
            Toki.removeStub(stub)
        }

        let future = service.request(TempConvert_CelsiusToFahrenheit(Celsius: "30"))

        let result = try await future.get()

        #expect(result.CelsiusToFahrenheitResult == "999")
        #expect(matched)
    }
}
