public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hierarchy: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var paymentOwnerId: String
        public var invoiceOwnerId: String
        public var parentId: String?
        public var hasChildren: Bool?
        public var childrenIds: [String]?

        public init(customerId: String, paymentOwnerId: String, invoiceOwnerId: String, parentId: String? = nil, hasChildren: Bool? = nil, childrenIds: [String]? = nil) {
            self.customerId = customerId
            self.paymentOwnerId = paymentOwnerId
            self.invoiceOwnerId = invoiceOwnerId
            self.parentId = parentId
            self.hasChildren = hasChildren
            self.childrenIds = childrenIds
        }
    }
}
