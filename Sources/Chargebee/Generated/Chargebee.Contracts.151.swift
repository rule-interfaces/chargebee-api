public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct OfferEvents: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var offerEvents: Chargebee.Path.OfferEvents { .init(contract: contract) }
}

extension Chargebee.Path.OfferEvents {
    public func create(_ headers: ChargebeeContracts8.OfferEvents.Request.CreateHeaders, _ request: ChargebeeContracts8.OfferEvents.Request.Create) async throws(Chargebee.Failure) {
        try await self.contract.offerEvents.create(headers, request)
    }
}
