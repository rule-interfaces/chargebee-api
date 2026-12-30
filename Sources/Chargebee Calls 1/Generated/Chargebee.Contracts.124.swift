public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Purchases: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var purchases: Chargebee.Path.Purchases { .init(contract: contract) }
}

extension Chargebee.Path.Purchases {
    public func create(
        customerId: String,
        paymentSourceId: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        invoiceInfo: ChargebeeContracts7.Purchases.Request.Create.InvoiceInfo? = nil,
        paymentSchedule: ChargebeeContracts7.Purchases.Request.Create.PaymentSchedule? = nil,
        statementDescriptor: ChargebeeContracts7.Purchases.Request.Create.StatementDescriptor? = nil,
        paymentIntent: ChargebeeContracts7.Purchases.Request.Create.PaymentIntent? = nil,
        purchaseItems: ChargebeeContracts7.Purchases.Request.Create.PurchaseItems? = nil,
        itemTiers: ChargebeeContracts7.Purchases.Request.Create.ItemTiers? = nil,
        shippingAddresses: ChargebeeContracts7.Purchases.Request.Create.ShippingAddresses? = nil,
        discounts: ChargebeeContracts7.Purchases.Request.Create.Discounts? = nil,
        subscriptionInfo: ChargebeeContracts7.Purchases.Request.Create.SubscriptionInfo? = nil,
        contractTerms: ChargebeeContracts7.Purchases.Request.Create.ContractTerms? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Reply.Create {
        try await self.contract.purchases.create(
            ChargebeeContracts7.Purchases.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Purchases.Request.Create(
                customerId: customerId,
                paymentSourceId: paymentSourceId,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                invoiceInfo: invoiceInfo,
                paymentSchedule: paymentSchedule,
                statementDescriptor: statementDescriptor,
                paymentIntent: paymentIntent,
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
