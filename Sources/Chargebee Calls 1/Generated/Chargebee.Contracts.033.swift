public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct CreditNotes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var creditNotes: Chargebee.Path.CreditNotes { .init(contract: contract) }
}

extension Chargebee.Path.CreditNotes {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts3.CreditNotes.Request.ListQuery.Id? = nil,
        customerId: ChargebeeContracts3.CreditNotes.Request.ListQuery.CustomerId? = nil,
        subscriptionId: ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId? = nil,
        referenceInvoiceId: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId? = nil,
        type: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue? = nil,
        reasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode? = nil,
        createReasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.CreateReasonCode? = nil,
        status: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status? = nil,
        date: ChargebeeContracts3.CreditNotes.Request.ListQuery.Date? = nil,
        total: ChargebeeContracts3.CreditNotes.Request.ListQuery.Total? = nil,
        priceType: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType? = nil,
        amountAllocated: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAllocated? = nil,
        amountRefunded: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountRefunded? = nil,
        amountAvailable: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAvailable? = nil,
        voidedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.VoidedAt? = nil,
        updatedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts3.CreditNotes.Request.ListQuery.SortBy? = nil,
        channel: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel? = nil,
        einvoice: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.List {
        try await self.contract.creditNotes.list(
            ChargebeeContracts3.CreditNotes.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                customerId: customerId,
                subscriptionId: subscriptionId,
                referenceInvoiceId: referenceInvoiceId,
                type: type,
                reasonCode: reasonCode,
                createReasonCode: createReasonCode,
                status: status,
                date: date,
                total: total,
                priceType: priceType,
                amountAllocated: amountAllocated,
                amountRefunded: amountRefunded,
                amountAvailable: amountAvailable,
                voidedAt: voidedAt,
                updatedAt: updatedAt,
                sortBy: sortBy,
                channel: channel,
                einvoice: einvoice
            ),
            ChargebeeContracts3.CreditNotes.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        type: ChargebeeContracts3.CreditNotes.Request.Create.TypeValue,
        referenceInvoiceId: String? = nil,
        customerId: String? = nil,
        total: Int64? = nil,
        reasonCode: ChargebeeContracts3.CreditNotes.Request.Create.ReasonCode? = nil,
        createReasonCode: String? = nil,
        date: Int64? = nil,
        customerNotes: String? = nil,
        currencyCode: String? = nil,
        comment: String? = nil,
        lineItems: ChargebeeContracts3.CreditNotes.Request.Create.LineItems? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Create {
        try await self.contract.creditNotes.create(
            ChargebeeContracts3.CreditNotes.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.CreditNotes.Request.Create(
                type: type,
                referenceInvoiceId: referenceInvoiceId,
                customerId: customerId,
                total: total,
                reasonCode: reasonCode,
                createReasonCode: createReasonCode,
                date: date,
                customerNotes: customerNotes,
                currencyCode: currencyCode,
                comment: comment,
                lineItems: lineItems,
                additional: additional
            )
        )
    }
}
