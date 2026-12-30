public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Estimates {
    public struct UpdateSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var updateSubscriptionForItems: Chargebee.Path.Estimates.UpdateSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.UpdateSubscriptionForItems {
    public func create(
        changesScheduledAt: Int64? = nil,
        changeOption: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ChangeOption? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        replaceItemsList: Bool? = nil,
        invoiceDate: Int64? = nil,
        billingCycles: Int32? = nil,
        termsToCharge: Int32? = nil,
        reactivateFrom: Int64? = nil,
        billingAlignmentMode: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        replaceCouponList: Bool? = nil,
        prorate: Bool? = nil,
        endOfTerm: Bool? = nil,
        forceTermReset: Bool? = nil,
        reactivate: Bool? = nil,
        includeDelayedCharges: Bool? = nil,
        useExistingBalances: Bool? = nil,
        invoiceImmediately: Bool? = nil,
        invoiceUsages: Bool? = nil,
        subscription: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription? = nil,
        billingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress? = nil,
        customer: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Customer? = nil,
        billingOverride: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingOverride? = nil,
        subscriptionItems: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts? = nil,
        itemTiers: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.updateSubscriptionForItems.create(
            ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create(
                changesScheduledAt: changesScheduledAt,
                changeOption: changeOption,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                replaceItemsList: replaceItemsList,
                invoiceDate: invoiceDate,
                billingCycles: billingCycles,
                termsToCharge: termsToCharge,
                reactivateFrom: reactivateFrom,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                replaceCouponList: replaceCouponList,
                prorate: prorate,
                endOfTerm: endOfTerm,
                forceTermReset: forceTermReset,
                reactivate: reactivate,
                includeDelayedCharges: includeDelayedCharges,
                useExistingBalances: useExistingBalances,
                invoiceImmediately: invoiceImmediately,
                invoiceUsages: invoiceUsages,
                subscription: subscription,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                customer: customer,
                billingOverride: billingOverride,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers
            )
        )
    }
}
