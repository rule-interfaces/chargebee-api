public import Chargebee_Contracts_4
public import Coder
public import Email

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
        layout: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Layout? = nil,
        businessEntityId: String? = nil,
        brandId: String? = nil,
        redirectUrl: String? = nil,
        couponIds: [String]? = nil,
        showBillingFrequencySelector: Bool? = nil,
        gifter: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.Gifter? = nil,
        subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.SubscriptionItems? = nil,
        itemTiers: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.ItemTiers? = nil,
        allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create.AllowedBillingFrequencies? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutGiftForItems.create(
            ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.CheckoutGiftForItems.Request.Create(
                layout: layout,
                businessEntityId: businessEntityId,
                brandId: brandId,
                redirectUrl: redirectUrl,
                couponIds: couponIds,
                showBillingFrequencySelector: showBillingFrequencySelector,
                gifter: gifter,
                subscriptionItems: subscriptionItems,
                itemTiers: itemTiers,
                allowedBillingFrequencies: allowedBillingFrequencies
            )
        )
    }
}
