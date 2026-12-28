public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.HostedPages {
    public struct CheckoutGiftForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var checkoutGiftForItems: Chargebee.Path.HostedPages.CheckoutGiftForItems { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CheckoutGiftForItems {
    public func create(
        _ headers: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutGiftForItems.create(headers, request)
    }
}
