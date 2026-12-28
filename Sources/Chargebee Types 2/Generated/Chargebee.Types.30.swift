public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var id: String?
        public var createdAt: Int64?
        public var modifiedAt: Int64?
        public var subscriptionIds: [String]?
        public var invoiceIds: [String]?

        public init(customerId: String, id: String? = nil, createdAt: Int64? = nil, modifiedAt: Int64? = nil, subscriptionIds: [String]? = nil, invoiceIds: [String]? = nil) {
            self.customerId = customerId
            self.id = id
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.subscriptionIds = subscriptionIds
            self.invoiceIds = invoiceIds
        }
    }
}
