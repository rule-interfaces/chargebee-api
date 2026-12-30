public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct Invoices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var invoices: Chargebee.Path.Invoices { .init(contract: contract) }
}

extension Chargebee.Path.Invoices {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts3.Invoices.Request.ListQuery.Id? = nil,
        subscriptionId: ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId? = nil,
        customerId: ChargebeeContracts3.Invoices.Request.ListQuery.CustomerId? = nil,
        recurring: ChargebeeContracts3.Invoices.Request.ListQuery.Recurring? = nil,
        status: ChargebeeContracts3.Invoices.Request.ListQuery.Status? = nil,
        priceType: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType? = nil,
        date: ChargebeeContracts3.Invoices.Request.ListQuery.Date? = nil,
        paidAt: ChargebeeContracts3.Invoices.Request.ListQuery.PaidAt? = nil,
        total: ChargebeeContracts3.Invoices.Request.ListQuery.Total? = nil,
        amountPaid: ChargebeeContracts3.Invoices.Request.ListQuery.AmountPaid? = nil,
        amountAdjusted: ChargebeeContracts3.Invoices.Request.ListQuery.AmountAdjusted? = nil,
        creditsApplied: ChargebeeContracts3.Invoices.Request.ListQuery.CreditsApplied? = nil,
        amountDue: ChargebeeContracts3.Invoices.Request.ListQuery.AmountDue? = nil,
        dunningStatus: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus? = nil,
        paymentOwner: ChargebeeContracts3.Invoices.Request.ListQuery.PaymentOwner? = nil,
        updatedAt: ChargebeeContracts3.Invoices.Request.ListQuery.UpdatedAt? = nil,
        channel: ChargebeeContracts3.Invoices.Request.ListQuery.Channel? = nil,
        voidedAt: ChargebeeContracts3.Invoices.Request.ListQuery.VoidedAt? = nil,
        voidReasonCode: ChargebeeContracts3.Invoices.Request.ListQuery.VoidReasonCode? = nil,
        sortBy: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy? = nil,
        exclude: ChargebeeContracts3.Invoices.Request.ListQuery.Exclude? = nil,
        einvoice: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.List {
        try await self.contract.invoices.list(
            ChargebeeContracts3.Invoices.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                subscriptionId: subscriptionId,
                customerId: customerId,
                recurring: recurring,
                status: status,
                priceType: priceType,
                date: date,
                paidAt: paidAt,
                total: total,
                amountPaid: amountPaid,
                amountAdjusted: amountAdjusted,
                creditsApplied: creditsApplied,
                amountDue: amountDue,
                dunningStatus: dunningStatus,
                paymentOwner: paymentOwner,
                updatedAt: updatedAt,
                channel: channel,
                voidedAt: voidedAt,
                voidReasonCode: voidReasonCode,
                sortBy: sortBy,
                exclude: exclude,
                einvoice: einvoice
            ),
            ChargebeeContracts3.Invoices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
