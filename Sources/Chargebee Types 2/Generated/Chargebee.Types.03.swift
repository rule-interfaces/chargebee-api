public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEntitlement: Hashable, Sendable, JSON.Coded {
        public var subscriptionId: String
        public var isOverridden: Bool
        public var isEnabled: Bool
        public var featureId: String?
        public var featureName: String?
        public var featureUnit: String?
        public var featureType: String?
        public var value: String?
        public var name: String?
        public var expiresAt: Int64?
        public var components: Chargebee.SubscriptionEntitlement.Components?

        public init(
            subscriptionId: String,
            isOverridden: Bool,
            isEnabled: Bool,
            featureId: String? = nil,
            featureName: String? = nil,
            featureUnit: String? = nil,
            featureType: String? = nil,
            value: String? = nil,
            name: String? = nil,
            expiresAt: Int64? = nil,
            components: Chargebee.SubscriptionEntitlement.Components? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.isOverridden = isOverridden
            self.isEnabled = isEnabled
            self.featureId = featureId
            self.featureName = featureName
            self.featureUnit = featureUnit
            self.featureType = featureType
            self.value = value
            self.name = name
            self.expiresAt = expiresAt
            self.components = components
        }
    }
}

extension Chargebee.SubscriptionEntitlement.Components {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverrides: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var name: String?

        public init(value: String? = nil, name: String? = nil) {
            self.value = value
            self.name = name
        }
    }
}

extension Chargebee.SubscriptionEntitlement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Components: Hashable, Sendable, JSON.Coded {
        public var entitlementOverrides: Chargebee.SubscriptionEntitlement.Components.EntitlementOverrides?

        public init(entitlementOverrides: Chargebee.SubscriptionEntitlement.Components.EntitlementOverrides? = nil) {
            self.entitlementOverrides = entitlementOverrides
        }
    }
}
