public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct CheckoutOneTimeForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var checkoutOneTimeForItems: Chargebee.Path.HostedPages.CheckoutOneTimeForItems { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CheckoutOneTimeForItems {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutOneTimeForItems.create(headers, request)
    }
}
