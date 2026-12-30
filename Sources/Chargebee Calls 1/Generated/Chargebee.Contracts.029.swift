public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoices {
    public struct CreateForChargeItemsAndCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var createForChargeItemsAndCharges: Chargebee.Path.Invoices.CreateForChargeItemsAndCharges { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.CreateForChargeItemsAndCharges {
    public func create(
        customerId: String? = nil,
        subscriptionId: String? = nil,
        currencyCode: String? = nil,
        invoiceNote: String? = nil,
        removeGeneralNote: Bool? = nil,
        poNumber: String? = nil,
        couponIds: [String]? = nil,
        authorizationTransactionId: String? = nil,
        paymentSourceId: String? = nil,
        autoCollection: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.AutoCollection? = nil,
        netTermDays: Int32? = nil,
        offlinePaymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.OfflinePaymentMethod? = nil,
        invoiceDate: Int64? = nil,
        createPendingInvoice: Bool? = nil,
        tokenId: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        retainPaymentSource: Bool? = nil,
        paymentInitiator: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentInitiator? = nil,
        shippingAddress: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ShippingAddress? = nil,
        statementDescriptor: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.StatementDescriptor? = nil,
        card: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Card? = nil,
        bankAccount: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.BankAccount? = nil,
        paymentMethod: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentMethod? = nil,
        paymentIntent: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.PaymentIntent? = nil,
        itemPrices: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemPrices? = nil,
        itemTiers: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.ItemTiers? = nil,
        charges: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Charges? = nil,
        notesToRemove: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.NotesToRemove? = nil,
        taxProvidersFields: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.TaxProvidersFields? = nil,
        discounts: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create.Discounts? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Reply.Create {
        try await self.contract.invoices.createForChargeItemsAndCharges.create(
            ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create(
                customerId: customerId,
                subscriptionId: subscriptionId,
                currencyCode: currencyCode,
                invoiceNote: invoiceNote,
                removeGeneralNote: removeGeneralNote,
                poNumber: poNumber,
                couponIds: couponIds,
                authorizationTransactionId: authorizationTransactionId,
                paymentSourceId: paymentSourceId,
                autoCollection: autoCollection,
                netTermDays: netTermDays,
                offlinePaymentMethod: offlinePaymentMethod,
                invoiceDate: invoiceDate,
                createPendingInvoice: createPendingInvoice,
                tokenId: tokenId,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                retainPaymentSource: retainPaymentSource,
                paymentInitiator: paymentInitiator,
                shippingAddress: shippingAddress,
                statementDescriptor: statementDescriptor,
                card: card,
                bankAccount: bankAccount,
                paymentMethod: paymentMethod,
                paymentIntent: paymentIntent,
                itemPrices: itemPrices,
                itemTiers: itemTiers,
                charges: charges,
                notesToRemove: notesToRemove,
                taxProvidersFields: taxProvidersFields,
                discounts: discounts,
                additional: additional
            )
        )
    }
}
