public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var attachedItems: Chargebee.Path.AttachedItems { .init(contract: contract) }
}

extension Chargebee.Path {
    public struct DifferentialPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var differentialPrices: Chargebee.Path.DifferentialPrices { .init(contract: contract) }
}

extension Chargebee.Path.DifferentialPrices {
    public func list(
        _ query: ChargebeeContracts6.DifferentialPrices.Request.ListQuery,
        _ headers: ChargebeeContracts6.DifferentialPrices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.List {
        try await self.contract.differentialPrices.list(query, headers)
    }
}
