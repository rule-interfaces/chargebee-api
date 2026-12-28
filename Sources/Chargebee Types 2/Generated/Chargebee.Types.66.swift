public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxWithheld: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var referenceNumber: String?
        public var description: String?
        public var date: Int64?
        public var amount: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(id: String, referenceNumber: String? = nil, description: String? = nil, date: Int64? = nil, amount: Int64? = nil, resourceVersion: Int64? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.referenceNumber = referenceNumber
            self.description = description
            self.date = date
            self.amount = amount
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}
