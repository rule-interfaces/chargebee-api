public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Orders: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var orders: Chargebee.Path.Orders { .init(contract: contract) }
}

extension Chargebee.Path.Orders {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        excludeDeletedCreditNotes: Bool? = nil,
        id: ChargebeeContracts4.Orders.Request.ListQuery.Id? = nil,
        invoiceId: ChargebeeContracts4.Orders.Request.ListQuery.InvoiceId? = nil,
        subscriptionId: ChargebeeContracts4.Orders.Request.ListQuery.SubscriptionId? = nil,
        status: ChargebeeContracts4.Orders.Request.ListQuery.Status? = nil,
        shippingDate: ChargebeeContracts4.Orders.Request.ListQuery.ShippingDate? = nil,
        shippedAt: ChargebeeContracts4.Orders.Request.ListQuery.ShippedAt? = nil,
        orderType: ChargebeeContracts4.Orders.Request.ListQuery.OrderType? = nil,
        orderDate: ChargebeeContracts4.Orders.Request.ListQuery.OrderDate? = nil,
        paidOn: ChargebeeContracts4.Orders.Request.ListQuery.PaidOn? = nil,
        updatedAt: ChargebeeContracts4.Orders.Request.ListQuery.UpdatedAt? = nil,
        createdAt: ChargebeeContracts4.Orders.Request.ListQuery.CreatedAt? = nil,
        resentStatus: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus? = nil,
        isResent: ChargebeeContracts4.Orders.Request.ListQuery.IsResent? = nil,
        originalOrderId: ChargebeeContracts4.Orders.Request.ListQuery.OriginalOrderId? = nil,
        sortBy: ChargebeeContracts4.Orders.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.List {
        try await self.contract.orders.list(
            ChargebeeContracts4.Orders.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                excludeDeletedCreditNotes: excludeDeletedCreditNotes,
                id: id,
                invoiceId: invoiceId,
                subscriptionId: subscriptionId,
                status: status,
                shippingDate: shippingDate,
                shippedAt: shippedAt,
                orderType: orderType,
                orderDate: orderDate,
                paidOn: paidOn,
                updatedAt: updatedAt,
                createdAt: createdAt,
                resentStatus: resentStatus,
                isResent: isResent,
                originalOrderId: originalOrderId,
                sortBy: sortBy
            ),
            ChargebeeContracts4.Orders.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        invoiceId: String,
        id: String? = nil,
        status: ChargebeeContracts4.Orders.Request.Create.Status? = nil,
        referenceId: String? = nil,
        fulfillmentStatus: String? = nil,
        note: String? = nil,
        trackingId: String? = nil,
        trackingUrl: String? = nil,
        batchId: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Create {
        try await self.contract.orders.create(
            ChargebeeContracts4.Orders.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.Create(
                invoiceId: invoiceId,
                id: id,
                status: status,
                referenceId: referenceId,
                fulfillmentStatus: fulfillmentStatus,
                note: note,
                trackingId: trackingId,
                trackingUrl: trackingUrl,
                batchId: batchId
            )
        )
    }
}
