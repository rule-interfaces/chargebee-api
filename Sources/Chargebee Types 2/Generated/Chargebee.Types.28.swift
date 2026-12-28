public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceRamp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemPriceId: String
        public var status: Chargebee.PriceRamp.Status
        public var createdAt: Int64
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var archivedAt: Int64?
        public var businessEntityId: String?
        public var rampIntervals: [Chargebee.PriceRamp.RampIntervals]?

        public init(
            id: String,
            itemPriceId: String,
            status: Chargebee.PriceRamp.Status,
            createdAt: Int64,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            archivedAt: Int64? = nil,
            businessEntityId: String? = nil,
            rampIntervals: [Chargebee.PriceRamp.RampIntervals]? = nil
        ) {
            self.id = id
            self.itemPriceId = itemPriceId
            self.status = status
            self.createdAt = createdAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.businessEntityId = businessEntityId
            self.rampIntervals = rampIntervals
        }
    }
}

extension Chargebee.PriceRamp.Status {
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

extension Chargebee.PriceRamp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.PriceRamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RampIntervals: Hashable, Sendable, JSON.Coded {
        public var startingBillingCycle: Int32
        public var endingBillingCycle: Int32?
        public var applyCatalogPrice: Bool?
        public var price: Int64?
        public var priceInDecimal: String?

        public init(startingBillingCycle: Int32, endingBillingCycle: Int32? = nil, applyCatalogPrice: Bool? = nil, price: Int64? = nil, priceInDecimal: String? = nil) {
            self.startingBillingCycle = startingBillingCycle
            self.endingBillingCycle = endingBillingCycle
            self.applyCatalogPrice = applyCatalogPrice
            self.price = price
            self.priceInDecimal = priceInDecimal
        }
    }
}
