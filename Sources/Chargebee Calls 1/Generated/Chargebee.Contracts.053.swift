public import Chargebee_Contracts_4
public import Coder
public import Email
public import JSON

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
        layout: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.Layout? = nil,
        businessEntityId: String? = nil,
        brandId: String? = nil,
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        redirectUrl: String? = nil,
        cancelUrl: String? = nil,
        passThruContent: String? = nil,
        showBillingFrequencySelector: Bool? = nil,
        checkoutControls: Chargebee.Encoded<JSON>? = nil,
        allowOfflinePaymentMethods: Bool? = nil,
        subscription: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.Subscription? = nil,
        customer: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.Customer? = nil,
        card: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.Card? = nil,
        billingAddress: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.ShippingAddress? = nil,
        contractTerm: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.ContractTerm? = nil,
        subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.Discounts? = nil,
        itemTiers: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.ItemTiers? = nil,
        entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.EntityIdentifiers? = nil,
        allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create.AllowedBillingFrequencies? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutNewForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutNewForItems.create(
            ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.CheckoutNewForItems.Request.Create(
                layout: layout,
                businessEntityId: businessEntityId,
                brandId: brandId,
                billingCycles: billingCycles,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                termsToCharge: termsToCharge,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                redirectUrl: redirectUrl,
                cancelUrl: cancelUrl,
                passThruContent: passThruContent,
                showBillingFrequencySelector: showBillingFrequencySelector,
                checkoutControls: checkoutControls,
                allowOfflinePaymentMethods: allowOfflinePaymentMethods,
                subscription: subscription,
                customer: customer,
                card: card,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                contractTerm: contractTerm,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                entityIdentifiers: entityIdentifiers,
                allowedBillingFrequencies: allowedBillingFrequencies
            )
        )
    }
}
