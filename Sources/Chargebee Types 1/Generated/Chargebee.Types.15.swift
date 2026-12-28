public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerEntitlement: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var isEnabled: Bool
        public var subscriptionId: String?
        public var featureId: String?
        public var value: String?
        public var name: String?

        public init(customerId: String, isEnabled: Bool, subscriptionId: String? = nil, featureId: String? = nil, value: String? = nil, name: String? = nil) {
            self.customerId = customerId
            self.isEnabled = isEnabled
            self.subscriptionId = subscriptionId
            self.featureId = featureId
            self.value = value
            self.name = name
        }
    }
}
