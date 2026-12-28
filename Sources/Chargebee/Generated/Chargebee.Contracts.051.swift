public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct ClaimGift: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var claimGift: Chargebee.Path.HostedPages.ClaimGift { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ClaimGift {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.ClaimGift.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.ClaimGift.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ClaimGift.Reply.Create {
        try await self.contract.hostedPages.claimGift.create(headers, request)
    }
}
