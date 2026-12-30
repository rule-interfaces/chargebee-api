public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.CreditNotes {
    public struct ImportCreditNote: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.CreditNotes {
    public var importCreditNote: Chargebee.Path.CreditNotes.ImportCreditNote { .init(contract: contract) }
}

extension Chargebee.Path.CreditNotes.ImportCreditNote {
    public func create(
        id: String,
        referenceInvoiceId: String,
        type: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.TypeValue,
        createReasonCode: String,
        date: Int64,
        customerId: String? = nil,
        subscriptionId: String? = nil,
        currencyCode: String? = nil,
        customerNotes: String? = nil,
        status: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Status? = nil,
        total: Int64? = nil,
        refundedAt: Int64? = nil,
        voidedAt: Int64? = nil,
        subTotal: Int64? = nil,
        roundOffAmount: Int64? = nil,
        fractionalCorrection: Int64? = nil,
        vatNumberPrefix: String? = nil,
        lineItems: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItems? = nil,
        lineItemTiers: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LineItemTiers? = nil,
        discounts: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Discounts? = nil,
        taxes: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Taxes? = nil,
        allocations: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.Allocations? = nil,
        linkedRefunds: ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create.LinkedRefunds? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.ImportCreditNote.Reply.Create {
        try await self.contract.creditNotes.importCreditNote.create(
            ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.CreditNotes.ImportCreditNote.Request.Create(
                id: id,
                referenceInvoiceId: referenceInvoiceId,
                type: type,
                createReasonCode: createReasonCode,
                date: date,
                customerId: customerId,
                subscriptionId: subscriptionId,
                currencyCode: currencyCode,
                customerNotes: customerNotes,
                status: status,
                total: total,
                refundedAt: refundedAt,
                voidedAt: voidedAt,
                subTotal: subTotal,
                roundOffAmount: roundOffAmount,
                fractionalCorrection: fractionalCorrection,
                vatNumberPrefix: vatNumberPrefix,
                lineItems: lineItems,
                lineItemTiers: lineItemTiers,
                discounts: discounts,
                taxes: taxes,
                allocations: allocations,
                linkedRefunds: linkedRefunds,
                additional: additional
            )
        )
    }
}
