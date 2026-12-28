public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Gifts {
    public struct CreateForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Gifts {
    public var createForItems: Chargebee.Path.Gifts.CreateForItems { .init(contract: contract) }
}

extension Chargebee.Path.Gifts.CreateForItems {
    public func create(
        _ headers: ChargebeeContracts4.Gifts.CreateForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Gifts.CreateForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Gifts.CreateForItems.Reply.Create {
        try await self.contract.gifts.createForItems.create(headers, request)
    }
}
