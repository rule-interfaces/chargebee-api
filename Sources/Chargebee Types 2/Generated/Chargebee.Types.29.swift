public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonSubscription: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var chargeId: String
        public var customerId: String?

        public init(invoiceId: String, chargeId: String, customerId: String? = nil) {
            self.invoiceId = invoiceId
            self.chargeId = chargeId
            self.customerId = customerId
        }
    }
}
