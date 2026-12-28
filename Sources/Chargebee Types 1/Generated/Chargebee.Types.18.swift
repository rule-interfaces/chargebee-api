public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayWebhookLog: Hashable, Sendable, JSON.Coded {
        public var webhookId: String?
        public var url: String?
        public var method: String?
        public var statusCode: String?
        public var gateway: String?
        public var idAtGateway: String?
        public var customerHandle: String?
        public var invoiceHandle: String?
        public var transactionHandle: String?
        public var paymentMethodHandle: String?
        public var gatewayCredentialHandle: String?
        public var paymentAttemptHandle: String?
        public var paymentIntentHandle: String?
        public var paymentMethodName: String?
        public var requestBody: String?
        public var responseBody: String?
        public var requestHeaders: String?
        public var responseHeaders: String?
        public var receivedAt: Int64?
        public var responseTime: Int64?

        public init(
            webhookId: String? = nil,
            url: String? = nil,
            method: String? = nil,
            statusCode: String? = nil,
            gateway: String? = nil,
            idAtGateway: String? = nil,
            customerHandle: String? = nil,
            invoiceHandle: String? = nil,
            transactionHandle: String? = nil,
            paymentMethodHandle: String? = nil,
            gatewayCredentialHandle: String? = nil,
            paymentAttemptHandle: String? = nil,
            paymentIntentHandle: String? = nil,
            paymentMethodName: String? = nil,
            requestBody: String? = nil,
            responseBody: String? = nil,
            requestHeaders: String? = nil,
            responseHeaders: String? = nil,
            receivedAt: Int64? = nil,
            responseTime: Int64? = nil
        ) {
            self.webhookId = webhookId
            self.url = url
            self.method = method
            self.statusCode = statusCode
            self.gateway = gateway
            self.idAtGateway = idAtGateway
            self.customerHandle = customerHandle
            self.invoiceHandle = invoiceHandle
            self.transactionHandle = transactionHandle
            self.paymentMethodHandle = paymentMethodHandle
            self.gatewayCredentialHandle = gatewayCredentialHandle
            self.paymentAttemptHandle = paymentAttemptHandle
            self.paymentIntentHandle = paymentIntentHandle
            self.paymentMethodName = paymentMethodName
            self.requestBody = requestBody
            self.responseBody = responseBody
            self.requestHeaders = requestHeaders
            self.responseHeaders = responseHeaders
            self.receivedAt = receivedAt
            self.responseTime = responseTime
        }
    }
}
