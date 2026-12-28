public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct CheckoutExistingForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var checkoutExistingForItems: Chargebee.Path.HostedPages.CheckoutExistingForItems { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CheckoutExistingForItems {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutExistingForItems.create(headers, request)
    }
}
