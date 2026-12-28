public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItemMetric: Hashable, Sendable, JSON.Coded {
        public var itemIdAtSource: String
        public var effectiveFrom: Int64
        public var createdAt: Int64
        public var customerId: String?
        public var omnichannelSubscriptionId: String?
        public var omnichannelSubscriptionItemId: String?
        public var mrrCurrency: String?
        public var mrrUnits: Int64?
        public var mrrNanos: Int64?
        public var calculatedAt: Int64?
        public var resourceVersion: Int64?

        public init(
            itemIdAtSource: String,
            effectiveFrom: Int64,
            createdAt: Int64,
            customerId: String? = nil,
            omnichannelSubscriptionId: String? = nil,
            omnichannelSubscriptionItemId: String? = nil,
            mrrCurrency: String? = nil,
            mrrUnits: Int64? = nil,
            mrrNanos: Int64? = nil,
            calculatedAt: Int64? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.itemIdAtSource = itemIdAtSource
            self.effectiveFrom = effectiveFrom
            self.createdAt = createdAt
            self.customerId = customerId
            self.omnichannelSubscriptionId = omnichannelSubscriptionId
            self.omnichannelSubscriptionItemId = omnichannelSubscriptionItemId
            self.mrrCurrency = mrrCurrency
            self.mrrUnits = mrrUnits
            self.mrrNanos = mrrNanos
            self.calculatedAt = calculatedAt
            self.resourceVersion = resourceVersion
        }
    }
}
