public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachedItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var parentItemId: String
        public var itemId: String
        public var type: Chargebee.AttachedItem.TypeValue
        public var createdAt: Int64
        public var deleted: Bool
        public var status: Chargebee.AttachedItem.Status?
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var billingCycles: Int32?
        public var chargeOnEvent: Chargebee.AttachedItem.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var channel: Chargebee.AttachedItem.Channel?
        public var businessEntityId: String?

        public init(
            id: String,
            parentItemId: String,
            itemId: String,
            type: Chargebee.AttachedItem.TypeValue,
            createdAt: Int64,
            deleted: Bool,
            status: Chargebee.AttachedItem.Status? = nil,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            billingCycles: Int32? = nil,
            chargeOnEvent: Chargebee.AttachedItem.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            channel: Chargebee.AttachedItem.Channel? = nil,
            businessEntityId: String? = nil
        ) {
            self.id = id
            self.parentItemId = parentItemId
            self.itemId = itemId
            self.type = type
            self.createdAt = createdAt
            self.deleted = deleted
            self.status = status
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.billingCycles = billingCycles
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.channel = channel
            self.businessEntityId = businessEntityId
        }
    }
}

extension Chargebee.AttachedItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "recommended": .recommended
            case "mandatory": .mandatory
            case "optional": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recommended: "recommended"
        case .mandatory: "mandatory"
        case .optional: "optional"
        case .other(let value): value
        }
    }
}

extension Chargebee.AttachedItem.Status {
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

extension Chargebee.AttachedItem.ChargeOnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscription_creation": .subscriptionCreation
            case "subscription_trial_start": .subscriptionTrialStart
            case "plan_activation": .planActivation
            case "subscription_activation": .subscriptionActivation
            case "contract_termination": .contractTermination
            case "on_demand": .onDemand
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscriptionCreation: "subscription_creation"
        case .subscriptionTrialStart: "subscription_trial_start"
        case .planActivation: "plan_activation"
        case .subscriptionActivation: "subscription_activation"
        case .contractTermination: "contract_termination"
        case .onDemand: "on_demand"
        case .other(let value): value
        }
    }
}

extension Chargebee.AttachedItem.Channel {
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

extension Chargebee.AttachedItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
        case other(String)
    }
}

extension Chargebee.AttachedItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.AttachedItem {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreation
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case onDemand
        case other(String)
    }
}

extension Chargebee.AttachedItem {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}
