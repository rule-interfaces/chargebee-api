public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverride: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isEnabled: Bool
        public var subscriptionId: String?
        public var entityId: String?
        public var entityType: String?
        public var featureId: String?
        public var featureName: String?
        public var value: String?
        public var name: String?
        public var expiresAt: Int64?
        public var effectiveFrom: Int64?

        public init(
            id: String,
            isEnabled: Bool,
            subscriptionId: String? = nil,
            entityId: String? = nil,
            entityType: String? = nil,
            featureId: String? = nil,
            featureName: String? = nil,
            value: String? = nil,
            name: String? = nil,
            expiresAt: Int64? = nil,
            effectiveFrom: Int64? = nil
        ) {
            self.id = id
            self.isEnabled = isEnabled
            self.subscriptionId = subscriptionId
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
            self.featureName = featureName
            self.value = value
            self.name = name
            self.expiresAt = expiresAt
            self.effectiveFrom = effectiveFrom
        }
    }
}
