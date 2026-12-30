public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Estimates {
    public struct CreateSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var createSubscriptionForItems: Chargebee.Path.Estimates.CreateSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.CreateSubscriptionForItems {
    public func create(
        billingCycles: Int32? = nil,
        mandatoryItemsToRemove: [String]? = nil,
        termsToCharge: Int32? = nil,
        billingAlignmentMode: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAlignmentMode? = nil,
        couponIds: [String]? = nil,
        invoiceImmediately: Bool? = nil,
        invoiceDate: Int64? = nil,
        clientProfileId: String? = nil,
        subscription: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Subscription? = nil,
        billingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ShippingAddress? = nil,
        customer: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Customer? = nil,
        contractTerm: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ContractTerm? = nil,
        subscriptionItems: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
        discounts: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.Discounts? = nil,
        itemTiers: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.ItemTiers? = nil,
        taxProvidersFields: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.createSubscriptionForItems.create(
            ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create(
                billingCycles: billingCycles,
                mandatoryItemsToRemove: mandatoryItemsToRemove,
                termsToCharge: termsToCharge,
                billingAlignmentMode: billingAlignmentMode,
                couponIds: couponIds,
                invoiceImmediately: invoiceImmediately,
                invoiceDate: invoiceDate,
                clientProfileId: clientProfileId,
                subscription: subscription,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                customer: customer,
                contractTerm: contractTerm,
                subscriptionItems: subscriptionItems,
                discounts: discounts,
                itemTiers: itemTiers,
                taxProvidersFields: taxProvidersFields
            )
        )
    }
}
