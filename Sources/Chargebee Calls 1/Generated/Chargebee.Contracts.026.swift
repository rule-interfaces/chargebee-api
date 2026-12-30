public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct GatewayRequestLogs: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gatewayRequestLogs: Chargebee.Path.GatewayRequestLogs { .init(contract: contract) }
}

extension Chargebee.Path.GatewayRequestLogs {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        logId: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.LogId? = nil,
        gateway: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Gateway? = nil,
        statusCode: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.StatusCode? = nil,
        method: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Method? = nil,
        url: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Url? = nil,
        customerHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.CustomerHandle? = nil,
        invoiceHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvoiceHandle? = nil,
        transactionHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.TransactionHandle? = nil,
        paymentMethodHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentMethodHandle? = nil,
        gatewayCredentialHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.GatewayCredentialHandle? = nil,
        paymentAttemptHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentAttemptHandle? = nil,
        paymentIntentHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentIntentHandle? = nil,
        operationName: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationName? = nil,
        operationType: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationType? = nil,
        source: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Source? = nil,
        invocationTime: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvocationTime? = nil,
        responseReceivedAt: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.ResponseReceivedAt? = nil,
        sortBy: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayRequestLogs.Reply.List {
        try await self.contract.gatewayRequestLogs.list(
            ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery(
                limit: limit,
                offset: offset,
                logId: logId,
                gateway: gateway,
                statusCode: statusCode,
                method: method,
                url: url,
                customerHandle: customerHandle,
                invoiceHandle: invoiceHandle,
                transactionHandle: transactionHandle,
                paymentMethodHandle: paymentMethodHandle,
                gatewayCredentialHandle: gatewayCredentialHandle,
                paymentAttemptHandle: paymentAttemptHandle,
                paymentIntentHandle: paymentIntentHandle,
                operationName: operationName,
                operationType: operationType,
                source: source,
                invocationTime: invocationTime,
                responseReceivedAt: responseReceivedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
