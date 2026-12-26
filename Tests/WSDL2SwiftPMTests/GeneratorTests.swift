import Foundation
import Testing

@testable import WSDL2SwiftPMCLI

@Test func generatedTypesAreSendable() throws {
    let wsdl = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appendingPathComponent("tempconvert.xml")
    let outputDirectory = FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(
        at: outputDirectory, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: outputDirectory) }

    try Core.main(
        out: outputDirectory.appendingPathComponent("WSDL.swift"),
        in: [wsdl.path],
        publicMemberwiseInit: true)

    let generated = try String(
        contentsOf: outputDirectory.appendingPathComponent("WSDL+TempConvert.swift"),
        encoding: .utf8)
    let types = generated.components(separatedBy: "\n")
        .filter { $0.contains("public struct TempConvert_") }

    #expect(types.count == 4)
    #expect(types.allSatisfy { $0.contains(": Sendable {") })
}
