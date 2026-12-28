public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct CheckoutNewForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var checkoutNewForItems: Chargebee.Path.HostedPages.CheckoutNewForItems { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CheckoutNewForItems {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutNewForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutNewForItems.create(headers, request)
    }
}
