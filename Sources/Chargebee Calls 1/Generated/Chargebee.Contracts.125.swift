public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.Purchases {
    public struct Estimate: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Purchases {
    public var estimate: Chargebee.Path.Purchases.Estimate { .init(contract: contract) }
}

extension Chargebee.Path.Purchases.Estimate {
    public func create(
        clientProfileId: String? = nil,
        customerId: String? = nil,
        customer: ChargebeeContracts7.Purchases.Estimate.Request.Create.Customer? = nil,
        billingAddress: ChargebeeContracts7.Purchases.Estimate.Request.Create.BillingAddress? = nil,
        purchaseItems: ChargebeeContracts7.Purchases.Estimate.Request.Create.PurchaseItems? = nil,
        itemTiers: ChargebeeContracts7.Purchases.Estimate.Request.Create.ItemTiers? = nil,
        shippingAddresses: ChargebeeContracts7.Purchases.Estimate.Request.Create.ShippingAddresses? = nil,
        discounts: ChargebeeContracts7.Purchases.Estimate.Request.Create.Discounts? = nil,
        subscriptionInfo: ChargebeeContracts7.Purchases.Estimate.Request.Create.SubscriptionInfo? = nil,
        contractTerms: ChargebeeContracts7.Purchases.Estimate.Request.Create.ContractTerms? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Estimate.Reply.Create {
        try await self.contract.purchases.estimate.create(
            ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Purchases.Estimate.Request.Create(
                clientProfileId: clientProfileId,
                customerId: customerId,
                customer: customer,
                billingAddress: billingAddress,
                purchaseItems: purchaseItems,
                itemTiers: itemTiers,
                shippingAddresses: shippingAddresses,
                discounts: discounts,
                subscriptionInfo: subscriptionInfo,
                contractTerms: contractTerms
            )
        )
    }
}
