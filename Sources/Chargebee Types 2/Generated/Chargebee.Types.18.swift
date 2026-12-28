public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuoteEntitlement: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.QuoteEntitlement.EntityType
        public var featureId: String
        public var isEnabled: Bool
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var value: String?
        public var startDate: Int64?
        public var endDate: Int64?
        public var isOverridden: Bool?
        public var featureName: String?
        public var featureUnit: String?
        public var featureType: String?
        public var name: String?
        public var metered: Bool?

        public init(
            entityId: String,
            entityType: Chargebee.QuoteEntitlement.EntityType,
            featureId: String,
            isEnabled: Bool,
            createdAt: Int64,
            modifiedAt: Int64,
            value: String? = nil,
            startDate: Int64? = nil,
            endDate: Int64? = nil,
            isOverridden: Bool? = nil,
            featureName: String? = nil,
            featureUnit: String? = nil,
            featureType: String? = nil,
            name: String? = nil,
            metered: Bool? = nil
        ) {
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
            self.isEnabled = isEnabled
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.value = value
            self.startDate = startDate
            self.endDate = endDate
            self.isOverridden = isOverridden
            self.featureName = featureName
            self.featureUnit = featureUnit
            self.featureType = featureType
            self.name = name
            self.metered = metered
        }
    }
}

extension Chargebee.QuoteEntitlement.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge_price": .chargePrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .chargePrice: "charge_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteEntitlement {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case chargePrice
        case other(String)
    }
}
