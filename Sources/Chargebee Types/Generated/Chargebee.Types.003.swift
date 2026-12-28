public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCharge: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var featureId: String
        public var usageFrom: Int64
        public var usageTo: Int64
        public var includedUsage: String?
        public var totalUsage: String?
        public var onDemandUsage: String?
        public var meteredItemPriceId: String?
        public var amount: String?
        public var currencyCode: String?

        public init(
            subscriptionId: String,
            featureId: String,
            usageFrom: Int64,
            usageTo: Int64,
            includedUsage: String? = nil,
            totalUsage: String? = nil,
            onDemandUsage: String? = nil,
            meteredItemPriceId: String? = nil,
            amount: String? = nil,
            currencyCode: String? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.featureId = featureId
            self.usageFrom = usageFrom
            self.usageTo = usageTo
            self.includedUsage = includedUsage
            self.totalUsage = totalUsage
            self.onDemandUsage = onDemandUsage
            self.meteredItemPriceId = meteredItemPriceId
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}
