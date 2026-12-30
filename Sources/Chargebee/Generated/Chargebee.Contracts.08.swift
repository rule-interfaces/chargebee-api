public import Chargebee_Calls_1
public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Order: Sendable {
        package let contract: ChargebeeContracts.API
        package let orderId: String
    }
}

extension Chargebee.Path {
    public func order(_ orderId: String) -> Chargebee.Path.Order { .init(contract: contract, orderId: orderId) }
}

extension Chargebee.Path.Order {
    public func assignOrderNumber(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.AssignOrderNumber {
        try await self.contract.orders.assignOrderNumber(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func resend(
        shippingDate: Int64? = nil,
        resendReason: String? = nil,
        orderLineItems: ChargebeeContracts4.Orders.Request.Resend.OrderLineItems? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Resend {
        try await self.contract.orders.resend(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.ResendHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.Resend(shippingDate: shippingDate, resendReason: resendReason, orderLineItems: orderLineItems)
        )
    }

    public func reopen(
        voidCancellationCreditNotes: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Reopen {
        try await self.contract.orders.reopen(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.ReopenHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.Reopen(voidCancellationCreditNotes: voidCancellationCreditNotes)
        )
    }

    public func cancel(
        cancellationReason: ChargebeeContracts4.Orders.Request.Cancel.CancellationReason,
        customerNotes: String? = nil,
        comment: String? = nil,
        cancelledAt: Int64? = nil,
        creditNote: ChargebeeContracts4.Orders.Request.Cancel.CreditNote? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Cancel {
        try await self.contract.orders.cancel(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.CancelHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.Cancel(cancellationReason: cancellationReason, customerNotes: customerNotes, comment: comment, cancelledAt: cancelledAt, creditNote: creditNote)
        )
    }

    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Get {
        try await self.contract.orders.get(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        referenceId: String? = nil,
        batchId: String? = nil,
        note: String? = nil,
        shippingDate: Int64? = nil,
        orderDate: Int64? = nil,
        cancelledAt: Int64? = nil,
        cancellationReason: ChargebeeContracts4.Orders.Request.Update.CancellationReason? = nil,
        shippedAt: Int64? = nil,
        deliveredAt: Int64? = nil,
        trackingUrl: String? = nil,
        trackingId: String? = nil,
        shipmentCarrier: String? = nil,
        fulfillmentStatus: String? = nil,
        status: ChargebeeContracts4.Orders.Request.Update.Status? = nil,
        shippingAddress: ChargebeeContracts4.Orders.Request.Update.ShippingAddress? = nil,
        orderLineItems: ChargebeeContracts4.Orders.Request.Update.OrderLineItems? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Update {
        try await self.contract.orders.update(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.Update(
                referenceId: referenceId,
                batchId: batchId,
                note: note,
                shippingDate: shippingDate,
                orderDate: orderDate,
                cancelledAt: cancelledAt,
                cancellationReason: cancellationReason,
                shippedAt: shippedAt,
                deliveredAt: deliveredAt,
                trackingUrl: trackingUrl,
                trackingId: trackingId,
                shipmentCarrier: shipmentCarrier,
                fulfillmentStatus: fulfillmentStatus,
                status: status,
                shippingAddress: shippingAddress,
                orderLineItems: orderLineItems
            )
        )
    }

    public func delete(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Delete {
        try await self.contract.orders.delete(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func createRefundableCreditNote(
        customerNotes: String? = nil,
        comment: String? = nil,
        creditNote: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.CreateRefundableCreditNote {
        try await self.contract.orders.createRefundableCreditNote(
            orderId: self.orderId,
            ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote(customerNotes: customerNotes, comment: comment, creditNote: creditNote)
        )
    }
}
