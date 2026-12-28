public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct PersonalizedOffers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var personalizedOffers: Chargebee.Path.PersonalizedOffers { .init(contract: contract) }
}

extension Chargebee.Path.PersonalizedOffers {
    public func create(
        _ headers: ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders,
        _ request: ChargebeeContracts8.PersonalizedOffers.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.PersonalizedOffers.Reply.Create {
        try await self.contract.personalizedOffers.create(headers, request)
    }
}
