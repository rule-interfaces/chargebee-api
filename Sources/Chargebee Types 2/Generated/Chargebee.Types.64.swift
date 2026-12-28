public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEntitlementsCreatedDetail: Hashable, Sendable, JSON.Coded {
        public var hasNext: Bool
        public var subscriptionId: String?

        public init(hasNext: Bool, subscriptionId: String? = nil) {
            self.hasNext = hasNext
            self.subscriptionId = subscriptionId
        }
    }
}
