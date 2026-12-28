public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummary: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var featureId: String
        public var aggregatedValue: String
        public var aggregatedFrom: Int64
        public var aggregatedTo: Int64
        public var attributes: [JSON]?

        public init(subscriptionId: String, featureId: String, aggregatedValue: String, aggregatedFrom: Int64, aggregatedTo: Int64, attributes: [JSON]? = nil) {
            self.subscriptionId = subscriptionId
            self.featureId = featureId
            self.aggregatedValue = aggregatedValue
            self.aggregatedFrom = aggregatedFrom
            self.aggregatedTo = aggregatedTo
            self.attributes = attributes
        }
    }
}
