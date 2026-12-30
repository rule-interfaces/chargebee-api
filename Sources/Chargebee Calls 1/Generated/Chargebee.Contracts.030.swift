public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoices {
    public struct ImportInvoice: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var importInvoice: Chargebee.Path.Invoices.ImportInvoice { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.ImportInvoice {
    public func create(
        id: String,
        date: Int64,
        total: Int64,
        currencyCode: String? = nil,
        customerId: String? = nil,
        subscriptionId: String? = nil,
        poNumber: String? = nil,
        priceType: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PriceType? = nil,
        taxOverrideReason: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.TaxOverrideReason? = nil,
        vatNumber: String? = nil,
        vatNumberPrefix: String? = nil,
        roundOff: Int64? = nil,
        status: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Status? = nil,
        voidedAt: Int64? = nil,
        voidReasonCode: String? = nil,
        isWrittenOff: Bool? = nil,
        writeOffAmount: Int64? = nil,
        writeOffDate: Int64? = nil,
        dueDate: Int64? = nil,
        netTermDays: Int32? = nil,
        hasAdvanceCharges: Bool? = nil,
        useForProration: Bool? = nil,
        paidAt: Int64? = nil,
        creditNote: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.CreditNote? = nil,
        billingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.BillingAddress? = nil,
        shippingAddress: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.ShippingAddress? = nil,
        lineItems: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItems? = nil,
        paymentReferenceNumbers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.PaymentReferenceNumbers? = nil,
        lineItemTiers: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemTiers? = nil,
        discounts: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Discounts? = nil,
        taxes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Taxes? = nil,
        payments: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Payments? = nil,
        notes: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.Notes? = nil,
        lineItemAddresses: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create.LineItemAddresses? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.ImportInvoice.Reply.Create {
        try await self.contract.invoices.importInvoice.create(
            ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.Invoices.ImportInvoice.Request.Create(
                id: id,
                date: date,
                total: total,
                currencyCode: currencyCode,
                customerId: customerId,
                subscriptionId: subscriptionId,
                poNumber: poNumber,
                priceType: priceType,
                taxOverrideReason: taxOverrideReason,
                vatNumber: vatNumber,
                vatNumberPrefix: vatNumberPrefix,
                roundOff: roundOff,
                status: status,
                voidedAt: voidedAt,
                voidReasonCode: voidReasonCode,
                isWrittenOff: isWrittenOff,
                writeOffAmount: writeOffAmount,
                writeOffDate: writeOffDate,
                dueDate: dueDate,
                netTermDays: netTermDays,
                hasAdvanceCharges: hasAdvanceCharges,
                useForProration: useForProration,
                paidAt: paidAt,
                creditNote: creditNote,
                billingAddress: billingAddress,
                shippingAddress: shippingAddress,
                lineItems: lineItems,
                paymentReferenceNumbers: paymentReferenceNumbers,
                lineItemTiers: lineItemTiers,
                discounts: discounts,
                taxes: taxes,
                payments: payments,
                notes: notes,
                lineItemAddresses: lineItemAddresses,
                additional: additional
            )
        )
    }
}
