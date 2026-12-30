public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct GatewayWebhookLogs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gatewayWebhookLogs: Chargebee.Path.GatewayWebhookLogs { .init(contract: contract) }
}

extension Chargebee.Path.GatewayWebhookLogs {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        webhookId: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.WebhookId? = nil,
        gateway: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.Gateway? = nil,
        statusCode: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.StatusCode? = nil,
        method: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.Method? = nil,
        url: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.Url? = nil,
        idAtGateway: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.IdAtGateway? = nil,
        customerHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.CustomerHandle? = nil,
        invoiceHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.InvoiceHandle? = nil,
        transactionHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.TransactionHandle? = nil,
        paymentMethodHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.PaymentMethodHandle? = nil,
        gatewayCredentialHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.GatewayCredentialHandle? = nil,
        paymentAttemptHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.PaymentAttemptHandle? = nil,
        paymentIntentHandle: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.PaymentIntentHandle? = nil,
        receivedAt: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.ReceivedAt? = nil,
        sortBy: ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayWebhookLogs.Reply.List {
        try await self.contract.gatewayWebhookLogs.list(
            ChargebeeContracts3.GatewayWebhookLogs.Request.ListQuery(
                limit: limit,
                offset: offset,
                webhookId: webhookId,
                gateway: gateway,
                statusCode: statusCode,
                method: method,
                url: url,
                idAtGateway: idAtGateway,
                customerHandle: customerHandle,
                invoiceHandle: invoiceHandle,
                transactionHandle: transactionHandle,
                paymentMethodHandle: paymentMethodHandle,
                gatewayCredentialHandle: gatewayCredentialHandle,
                paymentAttemptHandle: paymentAttemptHandle,
                paymentIntentHandle: paymentIntentHandle,
                receivedAt: receivedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts3.GatewayWebhookLogs.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
