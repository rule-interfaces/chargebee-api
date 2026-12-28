public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlement: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entityId: String?
        public var entityType: Chargebee.Entitlement.EntityType?
        public var featureId: String?
        public var featureName: String?
        public var value: String?
        public var name: String?

        public init(
            id: String,
            entityId: String? = nil,
            entityType: Chargebee.Entitlement.EntityType? = nil,
            featureId: String? = nil,
            featureName: String? = nil,
            value: String? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
            self.featureName = featureName
            self.value = value
            self.name = name
        }
    }
}

extension Chargebee.Entitlement.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Entitlement {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice
        case addonPrice
        case other(String)
    }
}
