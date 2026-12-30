public import Chargebee_Contracts_4
public import Coder
public import Email
public import JSON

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
        layout: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Layout? = nil,
        brandId: String? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        replaceItemsList: Bool? = nil,
        invoiceDate: Int64? = nil,
        billingCycles: Int32? = nil,
        termsToCharge: Int32? = nil,
        reactivateFrom: Int64? = nil,
        billingAlignmentMode: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        replaceCouponList: Bool? = nil,
        reactivate: Bool? = nil,
        forceTermReset: Bool? = nil,
        changeOption: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ChangeOption? = nil,
        changesScheduledAt: Int64? = nil,
        invoiceUsages: Bool? = nil,
        redirectUrl: String? = nil,
        cancelUrl: String? = nil,
        passThruContent: String? = nil,
        showBillingFrequencySelector: Bool? = nil,
        checkoutControls: Chargebee.Encoded<JSON>? = nil,
        allowOfflinePaymentMethods: Bool? = nil,
        subscription: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Subscription? = nil,
        customer: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Customer? = nil,
        card: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Card? = nil,
        contractTerm: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ContractTerm? = nil,
        subscriptionItems: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.Discounts? = nil,
        itemTiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.ItemTiers? = nil,
        entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.EntityIdentifiers? = nil,
        allowedBillingFrequencies: ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create.AllowedBillingFrequencies? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutExistingForItems.create(
            ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.CheckoutExistingForItems.Request.Create(
                layout: layout,
                brandId: brandId,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                replaceItemsList: replaceItemsList,
                invoiceDate: invoiceDate,
                billingCycles: billingCycles,
                termsToCharge: termsToCharge,
                reactivateFrom: reactivateFrom,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                replaceCouponList: replaceCouponList,
                reactivate: reactivate,
                forceTermReset: forceTermReset,
                changeOption: changeOption,
                changesScheduledAt: changesScheduledAt,
                invoiceUsages: invoiceUsages,
                redirectUrl: redirectUrl,
                cancelUrl: cancelUrl,
                passThruContent: passThruContent,
                showBillingFrequencySelector: showBillingFrequencySelector,
                checkoutControls: checkoutControls,
                allowOfflinePaymentMethods: allowOfflinePaymentMethods,
                subscription: subscription,
                customer: customer,
                card: card,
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
