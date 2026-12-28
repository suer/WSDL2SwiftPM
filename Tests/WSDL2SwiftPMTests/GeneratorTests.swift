import Testing

private func isSendable<T: Sendable>(_: T.Type) -> Bool { true }
private func isSendable<T>(_: T.Type) -> Bool { false }

@Test func generatedTypesAreSendable() {
    #expect(isSendable(TempConvert_CelsiusToFahrenheit.self))
    #expect(isSendable(TempConvert_CelsiusToFahrenheitResponse.self))
    #expect(isSendable(TempConvert_FahrenheitToCelsius.self))
    #expect(isSendable(TempConvert_FahrenheitToCelsiusResponse.self))
}
