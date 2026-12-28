public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayRequestLog: Hashable, Sendable, JSON.Coded {
        public var logId: String?
        public var url: String?
        public var statusCode: String?
        public var method: String?
        public var requestBody: String?
        public var responseBody: String?
        public var requestHeaders: String?
        public var responseHeaders: String?
        public var gateway: String?
        public var customerHandle: String?
        public var invoiceHandle: String?
        public var transactionHandle: String?
        public var paymentMethodHandle: String?
        public var gatewayCredentialHandle: String?
        public var paymentAttemptHandle: String?
        public var paymentIntentHandle: String?
        public var paymentMethodName: String?
        public var operationName: String?
        public var operationType: String?
        public var actionType: String?
        public var source: String?
        public var traceIdHash: String?
        public var invocationTime: Int64?
        public var responseReceivedAt: Int64?
        public var responseTime: Int64?

        public init(
            logId: String? = nil,
            url: String? = nil,
            statusCode: String? = nil,
            method: String? = nil,
            requestBody: String? = nil,
            responseBody: String? = nil,
            requestHeaders: String? = nil,
            responseHeaders: String? = nil,
            gateway: String? = nil,
            customerHandle: String? = nil,
            invoiceHandle: String? = nil,
            transactionHandle: String? = nil,
            paymentMethodHandle: String? = nil,
            gatewayCredentialHandle: String? = nil,
            paymentAttemptHandle: String? = nil,
            paymentIntentHandle: String? = nil,
            paymentMethodName: String? = nil,
            operationName: String? = nil,
            operationType: String? = nil,
            actionType: String? = nil,
            source: String? = nil,
            traceIdHash: String? = nil,
            invocationTime: Int64? = nil,
            responseReceivedAt: Int64? = nil,
            responseTime: Int64? = nil
        ) {
            self.logId = logId
            self.url = url
            self.statusCode = statusCode
            self.method = method
            self.requestBody = requestBody
            self.responseBody = responseBody
            self.requestHeaders = requestHeaders
            self.responseHeaders = responseHeaders
            self.gateway = gateway
            self.customerHandle = customerHandle
            self.invoiceHandle = invoiceHandle
            self.transactionHandle = transactionHandle
            self.paymentMethodHandle = paymentMethodHandle
            self.gatewayCredentialHandle = gatewayCredentialHandle
            self.paymentAttemptHandle = paymentAttemptHandle
            self.paymentIntentHandle = paymentIntentHandle
            self.paymentMethodName = paymentMethodName
            self.operationName = operationName
            self.operationType = operationType
            self.actionType = actionType
            self.source = source
            self.traceIdHash = traceIdHash
            self.invocationTime = invocationTime
            self.responseReceivedAt = responseReceivedAt
            self.responseTime = responseTime
        }
    }
}
