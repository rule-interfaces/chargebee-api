public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemEntitlement: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemId: String?
        public var itemType: Chargebee.ItemEntitlement.ItemType?
        public var featureId: String?
        public var featureName: String?
        public var value: String?
        public var name: String?

        public init(
            id: String,
            itemId: String? = nil,
            itemType: Chargebee.ItemEntitlement.ItemType? = nil,
            featureId: String? = nil,
            featureName: String? = nil,
            value: String? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.itemId = itemId
            self.itemType = itemType
            self.featureId = featureId
            self.featureName = featureName
            self.value = value
            self.name = name
        }
    }
}

extension Chargebee.ItemEntitlement.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            case "subscription": .subscription
            case "item": .item
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .subscription: "subscription"
        case .item: "item"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemEntitlement {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case subscription
        case item
        case other(String)
    }
}
