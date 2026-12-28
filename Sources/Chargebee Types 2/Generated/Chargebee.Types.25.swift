public import Chargebee_Types_1
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Chargebee.Item.TypeValue
        public var isGiftable: Bool
        public var enabledForCheckout: Bool
        public var enabledInPortal: Bool
        public var metered: Bool
        public var deleted: Bool
        public var externalName: String?
        public var description: String?
        public var status: Chargebee.Item.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var itemFamilyId: String?
        public var isShippable: Bool?
        public var redirectUrl: String?
        public var includedInMrr: Bool?
        public var itemApplicability: Chargebee.Item.ItemApplicability?
        public var giftClaimRedirectUrl: String?
        public var unit: String?
        public var usageCalculation: Chargebee.Item.UsageCalculation?
        public var isPercentagePricing: Bool?
        public var archivedAt: Int64?
        public var channel: Chargebee.Item.Channel?
        public var metadata: JSON?
        public var businessEntityId: String?
        public var applicableItems: [Chargebee.Item.ApplicableItems]?
        public var bundleItems: [Chargebee.Item.BundleItems]?
        public var bundleConfiguration: Chargebee.Item.BundleConfiguration?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            type: Chargebee.Item.TypeValue,
            isGiftable: Bool,
            enabledForCheckout: Bool,
            enabledInPortal: Bool,
            metered: Bool,
            deleted: Bool,
            externalName: String? = nil,
            description: String? = nil,
            status: Chargebee.Item.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            itemFamilyId: String? = nil,
            isShippable: Bool? = nil,
            redirectUrl: String? = nil,
            includedInMrr: Bool? = nil,
            itemApplicability: Chargebee.Item.ItemApplicability? = nil,
            giftClaimRedirectUrl: String? = nil,
            unit: String? = nil,
            usageCalculation: Chargebee.Item.UsageCalculation? = nil,
            isPercentagePricing: Bool? = nil,
            archivedAt: Int64? = nil,
            channel: Chargebee.Item.Channel? = nil,
            metadata: JSON? = nil,
            businessEntityId: String? = nil,
            applicableItems: [Chargebee.Item.ApplicableItems]? = nil,
            bundleItems: [Chargebee.Item.BundleItems]? = nil,
            bundleConfiguration: Chargebee.Item.BundleConfiguration? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.isGiftable = isGiftable
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.metered = metered
            self.deleted = deleted
            self.externalName = externalName
            self.description = description
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.itemFamilyId = itemFamilyId
            self.isShippable = isShippable
            self.redirectUrl = redirectUrl
            self.includedInMrr = includedInMrr
            self.itemApplicability = itemApplicability
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.unit = unit
            self.usageCalculation = usageCalculation
            self.isPercentagePricing = isPercentagePricing
            self.archivedAt = archivedAt
            self.channel = channel
            self.metadata = metadata
            self.businessEntityId = businessEntityId
            self.applicableItems = applicableItems
            self.bundleItems = bundleItems
            self.bundleConfiguration = bundleConfiguration
            self.additional = additional
        }
    }
}

extension Chargebee.Item.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.ItemApplicability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.UsageCalculation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum_of_usages": .sumOfUsages
            case "last_usage": .lastUsage
            case "max_usage": .maxUsage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sumOfUsages: "sum_of_usages"
        case .lastUsage: "last_usage"
        case .maxUsage: "max_usage"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "app_store": .appStore
            case "play_store": .playStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .appStore: "app_store"
        case .playStore: "play_store"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.BundleItems.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Item.BundleItems {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Item {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.Item {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Item {
    public enum ItemApplicability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case restricted
        case other(String)
    }
}

extension Chargebee.Item {
    public enum UsageCalculation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sumOfUsages
        case lastUsage
        case maxUsage
        case other(String)
    }
}

extension Chargebee.Item {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicableItems: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Chargebee.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundleItems: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var itemType: Chargebee.Item.BundleItems.ItemType?
        public var quantity: Int32?
        public var priceAllocation: JSON.Decimal?

        public init(itemId: String, itemType: Chargebee.Item.BundleItems.ItemType? = nil, quantity: Int32? = nil, priceAllocation: JSON.Decimal? = nil) {
            self.itemId = itemId
            self.itemType = itemType
            self.quantity = quantity
            self.priceAllocation = priceAllocation
        }
    }
}

extension Chargebee.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BundleConfiguration: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
