public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRetryContext: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var retrySegmentId: String
        public var retrySegmentName: String?
        public var retrySettings: JSON?

        public init(invoiceId: String, retrySegmentId: String, retrySegmentName: String? = nil, retrySettings: JSON? = nil) {
            self.invoiceId = invoiceId
            self.retrySegmentId = retrySegmentId
            self.retrySegmentName = retrySegmentName
            self.retrySettings = retrySettings
        }
    }
}
