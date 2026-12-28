public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct OfferFulfillments: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var offerFulfillments: Chargebee.Path.OfferFulfillments { .init(contract: contract) }
}

extension Chargebee.Path.OfferFulfillments {
    public func create(
        _ headers: ChargebeeContracts8.OfferFulfillments.Request.CreateHeaders,
        _ request: ChargebeeContracts8.OfferFulfillments.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.OfferFulfillments.Reply.Create {
        try await self.contract.offerFulfillments.create(headers, request)
    }
}
