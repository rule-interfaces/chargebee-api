public import Chargebee_Contracts_1
public import Coder
public import Email

extension Chargebee.Path {
    public struct Subscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var subscriptions: Chargebee.Path.Subscriptions { .init(contract: contract) }
}

extension Chargebee.Path.Subscriptions {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts1.Subscriptions.Request.ListQuery.Id? = nil,
        customerId: ChargebeeContracts1.Subscriptions.Request.ListQuery.CustomerId? = nil,
        itemId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemId? = nil,
        itemPriceId: ChargebeeContracts1.Subscriptions.Request.ListQuery.ItemPriceId? = nil,
        status: ChargebeeContracts1.Subscriptions.Request.ListQuery.Status? = nil,
        cancelReason: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReason? = nil,
        cancelReasonCode: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelReasonCode? = nil,
        remainingBillingCycles: ChargebeeContracts1.Subscriptions.Request.ListQuery.RemainingBillingCycles? = nil,
        createdAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CreatedAt? = nil,
        activatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.ActivatedAt? = nil,
        nextBillingAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.NextBillingAt? = nil,
        cancelledAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.CancelledAt? = nil,
        hasScheduledChanges: ChargebeeContracts1.Subscriptions.Request.ListQuery.HasScheduledChanges? = nil,
        updatedAt: ChargebeeContracts1.Subscriptions.Request.ListQuery.UpdatedAt? = nil,
        offlinePaymentMethod: ChargebeeContracts1.Subscriptions.Request.ListQuery.OfflinePaymentMethod? = nil,
        autoCloseInvoices: ChargebeeContracts1.Subscriptions.Request.ListQuery.AutoCloseInvoices? = nil,
        overrideRelationship: ChargebeeContracts1.Subscriptions.Request.ListQuery.OverrideRelationship? = nil,
        sortBy: ChargebeeContracts1.Subscriptions.Request.ListQuery.SortBy? = nil,
        businessEntityId: ChargebeeContracts1.Subscriptions.Request.ListQuery.BusinessEntityId? = nil,
        channel: ChargebeeContracts1.Subscriptions.Request.ListQuery.Channel? = nil,
        decommissioned: ChargebeeContracts1.Subscriptions.Request.ListQuery.Decommissioned? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.List {
        try await self.contract.subscriptions.list(
            ChargebeeContracts1.Subscriptions.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                customerId: customerId,
                itemId: itemId,
                itemPriceId: itemPriceId,
                status: status,
                cancelReason: cancelReason,
                cancelReasonCode: cancelReasonCode,
                remainingBillingCycles: remainingBillingCycles,
                createdAt: createdAt,
                activatedAt: activatedAt,
                nextBillingAt: nextBillingAt,
                cancelledAt: cancelledAt,
                hasScheduledChanges: hasScheduledChanges,
                updatedAt: updatedAt,
                offlinePaymentMethod: offlinePaymentMethod,
                autoCloseInvoices: autoCloseInvoices,
                overrideRelationship: overrideRelationship,
                sortBy: sortBy,
                businessEntityId: businessEntityId,
                channel: channel,
                decommissioned: decommissioned
            ),
            ChargebeeContracts1.Subscriptions.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
