public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Estimates {
    public struct CreateInvoiceForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var createInvoiceForItems: Chargebee.Path.Estimates.CreateInvoiceForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.CreateInvoiceForItems {
    public func create(
        currencyCode: String? = nil,
        invoiceNote: String? = nil,
        removeGeneralNote: Bool? = nil,
        couponIds: [String]? = nil,
        authorizationTransactionId: String? = nil,
        paymentSourceId: String? = nil,
        autoCollection: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.AutoCollection? = nil,
        invoiceDate: Int64? = nil,
        invoice: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Invoice? = nil,
        shippingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ShippingAddress? = nil,
        billingAddress: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.BillingAddress? = nil,
        itemPrices: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemPrices? = nil,
        itemTiers: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.ItemTiers? = nil,
        charges: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Charges? = nil,
        notesToRemove: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.NotesToRemove? = nil,
        discounts: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.Discounts? = nil,
        taxProvidersFields: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create.TaxProvidersFields? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateInvoiceForItems.Reply.Create {
        try await self.contract.estimates.createInvoiceForItems.create(
            ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create(
                currencyCode: currencyCode,
                invoiceNote: invoiceNote,
                removeGeneralNote: removeGeneralNote,
                couponIds: couponIds,
                authorizationTransactionId: authorizationTransactionId,
                paymentSourceId: paymentSourceId,
                autoCollection: autoCollection,
                invoiceDate: invoiceDate,
                invoice: invoice,
                shippingAddress: shippingAddress,
                billingAddress: billingAddress,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                notesToRemove: notesToRemove,
                discounts: discounts,
                taxProvidersFields: taxProvidersFields
            )
        )
    }
}
