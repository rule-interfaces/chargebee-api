public import Chargebee_Contracts_4
public import Coder
public import Email
public import JSON

extension Chargebee.Path.HostedPages {
    public struct CheckoutOneTimeForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var checkoutOneTimeForItems: Chargebee.Path.HostedPages.CheckoutOneTimeForItems { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CheckoutOneTimeForItems {
    public func create(
        businessEntityId: String? = nil,
        brandId: String? = nil,
        layout: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Layout? = nil,
        invoiceNote: String? = nil,
        couponIds: [String]? = nil,
        currencyCode: String? = nil,
        redirectUrl: String? = nil,
        cancelUrl: String? = nil,
        passThruContent: String? = nil,
        allowOfflinePaymentMethods: Bool? = nil,
        checkoutControls: Chargebee.Encoded<JSON>? = nil,
        customer: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Customer? = nil,
        invoice: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Invoice? = nil,
        card: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Card? = nil,
        billingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ShippingAddress? = nil,
        itemPrices: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemPrices? = nil,
        itemTiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.ItemTiers? = nil,
        charges: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Charges? = nil,
        discounts: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.Discounts? = nil,
        entityIdentifiers: ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create.EntityIdentifiers? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Reply.Create {
        try await self.contract.hostedPages.checkoutOneTimeForItems.create(
            ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.CheckoutOneTimeForItems.Request.Create(
                businessEntityId: businessEntityId,
                brandId: brandId,
                layout: layout,
                invoiceNote: invoiceNote,
                couponIds: couponIds,
                currencyCode: currencyCode,
                redirectUrl: redirectUrl,
                cancelUrl: cancelUrl,
                passThruContent: passThruContent,
                allowOfflinePaymentMethods: allowOfflinePaymentMethods,
                checkoutControls: checkoutControls,
                customer: customer,
                invoice: invoice,
                card: card,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                discounts: discounts,
                entityIdentifiers: entityIdentifiers
            )
        )
    }
}
