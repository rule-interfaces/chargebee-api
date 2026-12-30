public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.Orders {
    public struct ImportOrder: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Orders {
    public var importOrder: Chargebee.Path.Orders.ImportOrder { .init(contract: contract) }
}

extension Chargebee.Path.Orders.ImportOrder {
    public func create(
        invoiceId: String,
        status: ChargebeeContracts4.Orders.ImportOrder.Request.Create.Status,
        createdAt: Int64,
        orderDate: Int64,
        shippingDate: Int64,
        id: String? = nil,
        documentNumber: String? = nil,
        subscriptionId: String? = nil,
        customerId: String? = nil,
        referenceId: String? = nil,
        fulfillmentStatus: String? = nil,
        note: String? = nil,
        trackingId: String? = nil,
        trackingUrl: String? = nil,
        batchId: String? = nil,
        shipmentCarrier: String? = nil,
        shippingCutOffDate: Int64? = nil,
        deliveredAt: Int64? = nil,
        shippedAt: Int64? = nil,
        cancelledAt: Int64? = nil,
        cancellationReason: ChargebeeContracts4.Orders.ImportOrder.Request.Create.CancellationReason? = nil,
        refundableCreditsIssued: Int64? = nil,
        shippingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.ShippingAddress? = nil,
        billingAddress: ChargebeeContracts4.Orders.ImportOrder.Request.Create.BillingAddress? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.ImportOrder.Reply.Create {
        try await self.contract.orders.importOrder.create(
            ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.Orders.ImportOrder.Request.Create(
                invoiceId: invoiceId,
                status: status,
                createdAt: createdAt,
                orderDate: orderDate,
                shippingDate: shippingDate,
                id: id,
                documentNumber: documentNumber,
                subscriptionId: subscriptionId,
                customerId: customerId,
                referenceId: referenceId,
                fulfillmentStatus: fulfillmentStatus,
                note: note,
                trackingId: trackingId,
                trackingUrl: trackingUrl,
                batchId: batchId,
                shipmentCarrier: shipmentCarrier,
                shippingCutOffDate: shippingCutOffDate,
                deliveredAt: deliveredAt,
                shippedAt: shippedAt,
                cancelledAt: cancelledAt,
                cancellationReason: cancellationReason,
                refundableCreditsIssued: refundableCreditsIssued,
                shippingAddress: shippingAddress,
                billingAddress: billingAddress
            )
        )
    }
}
