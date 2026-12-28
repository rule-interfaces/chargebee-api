public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct RevenueRecognition: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var revenueRecognition: Chargebee.Path.Exports.RevenueRecognition { .init(contract: contract) }
}

extension Chargebee.Path.Exports.RevenueRecognition {
    public func create(
        _ headers: ChargebeeContracts5.Exports.RevenueRecognition.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.RevenueRecognition.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.RevenueRecognition.Reply.Create {
        try await self.contract.exports.revenueRecognition.create(headers, request)
    }
}
