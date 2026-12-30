public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Quotes {
    public struct UpdateSubscriptionQuoteForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Quotes {
    public var updateSubscriptionQuoteForItems: Chargebee.Path.Quotes.UpdateSubscriptionQuoteForItems { .init(contract: contract) }
}

extension Chargebee.Path.Quotes.UpdateSubscriptionQuoteForItems {
    public func create(
        name: String? = nil,
        notes: String? = nil,
        expiresAt: Int64? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        replaceItemsList: Bool? = nil,
        billingCycles: Int32? = nil,
        termsToCharge: Int32? = nil,
        reactivateFrom: Int64? = nil,
        billingAlignmentMode: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        replaceCouponList: Bool? = nil,
        changeOption: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ChangeOption? = nil,
        changesScheduledAt: Int64? = nil,
        forceTermReset: Bool? = nil,
        reactivate: Bool? = nil,
        netTermDays: Int32? = nil,
        subscription: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Subscription? = nil,
        billingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ShippingAddress? = nil,
        customer: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Customer? = nil,
        contractTerm: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ContractTerm? = nil,
        subscriptionItems: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Discounts? = nil,
        itemTiers: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.ItemTiers? = nil,
        coupons: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.Coupons? = nil,
        entitlementOverrides: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create.EntitlementOverrides? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Reply.Create {
        try await self.contract.quotes.updateSubscriptionQuoteForItems.create(
            ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create(
                name: name,
                notes: notes,
                expiresAt: expiresAt,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                replaceItemsList: replaceItemsList,
                billingCycles: billingCycles,
                termsToCharge: termsToCharge,
                reactivateFrom: reactivateFrom,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                replaceCouponList: replaceCouponList,
                changeOption: changeOption,
                changesScheduledAt: changesScheduledAt,
                forceTermReset: forceTermReset,
                reactivate: reactivate,
                netTermDays: netTermDays,
                subscription: subscription,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                customer: customer,
                contractTerm: contractTerm,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                coupons: coupons,
                entitlementOverrides: entitlementOverrides,
                additional: additional
            )
        )
    }
}
