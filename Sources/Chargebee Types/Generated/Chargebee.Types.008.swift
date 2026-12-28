public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultedPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var creditCardId: String
        public var createdAt: Int64
        public var modifiedAt: Int64

        public init(id: String, customerId: String, creditCardId: String, createdAt: Int64, modifiedAt: Int64) {
            self.id = id
            self.customerId = customerId
            self.creditCardId = creditCardId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}
