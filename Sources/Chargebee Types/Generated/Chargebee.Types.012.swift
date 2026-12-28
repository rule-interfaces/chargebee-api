public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageEvent: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var deduplicationId: String
        public var usageTimestamp: Int64
        public var properties: JSON

        public init(subscriptionId: String, deduplicationId: String, usageTimestamp: Int64, properties: JSON) {
            self.subscriptionId = subscriptionId
            self.deduplicationId = deduplicationId
            self.usageTimestamp = usageTimestamp
            self.properties = properties
        }
    }
}
