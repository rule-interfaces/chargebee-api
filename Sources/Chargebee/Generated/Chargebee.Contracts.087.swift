public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct PriceVariants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var priceVariants: Chargebee.Path.Exports.PriceVariants { .init(contract: contract) }
}

extension Chargebee.Path.Exports.PriceVariants {
    public func create(
        _ headers: ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.PriceVariants.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.PriceVariants.Reply.Create {
        try await self.contract.exports.priceVariants.create(headers, request)
    }
}
