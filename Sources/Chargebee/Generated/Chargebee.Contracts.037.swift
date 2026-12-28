public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct Gifts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gifts: Chargebee.Path.Gifts { .init(contract: contract) }
}

extension Chargebee.Path.Gifts {
    public func list(
        _ query: ChargebeeContracts4.Gifts.Request.ListQuery,
        _ headers: ChargebeeContracts4.Gifts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Gifts.Reply.List {
        try await self.contract.gifts.list(query, headers)
    }
}
