public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct DifferentialPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var differentialPrices: Chargebee.Path.Exports.DifferentialPrices { .init(contract: contract) }
}

extension Chargebee.Path.Exports.DifferentialPrices {
    public func create(
        _ headers: ChargebeeContracts5.Exports.DifferentialPrices.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.DifferentialPrices.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.DifferentialPrices.Reply.Create {
        try await self.contract.exports.differentialPrices.create(headers, request)
    }
}
