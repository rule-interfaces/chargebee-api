public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var entityType: Chargebee.Comment.EntityType
        public var notes: String
        public var createdAt: Int64
        public var type: Chargebee.Comment.TypeValue
        public var entityId: String
        public var addedBy: String?
        public var businessEntityId: String?

        public init(
            id: String,
            entityType: Chargebee.Comment.EntityType,
            notes: String,
            createdAt: Int64,
            type: Chargebee.Comment.TypeValue,
            entityId: String,
            addedBy: String? = nil,
            businessEntityId: String? = nil
        ) {
            self.id = id
            self.entityType = entityType
            self.notes = notes
            self.createdAt = createdAt
            self.type = type
            self.entityId = entityId
            self.addedBy = addedBy
            self.businessEntityId = businessEntityId
        }
    }
}

extension Chargebee.Comment.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "subscription": .subscription
            case "invoice": .invoice
            case "quote": .quote
            case "credit_note": .creditNote
            case "transaction": .transaction
            case "plan": .plan
            case "addon": .addon
            case "coupon": .coupon
            case "order": .order
            case "business_entity": .businessEntity
            case "item_family": .itemFamily
            case "item": .item
            case "item_price": .itemPrice
            case "price_variant": .priceVariant
            case "task": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .subscription: "subscription"
        case .invoice: "invoice"
        case .quote: "quote"
        case .creditNote: "credit_note"
        case .transaction: "transaction"
        case .plan: "plan"
        case .addon: "addon"
        case .coupon: "coupon"
        case .order: "order"
        case .businessEntity: "business_entity"
        case .itemFamily: "item_family"
        case .item: "item"
        case .itemPrice: "item_price"
        case .priceVariant: "price_variant"
        case .task: "task"
        case .other(let value): value
        }
    }
}

extension Chargebee.Comment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension Chargebee.Comment {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case quote
        case creditNote
        case transaction
        case plan
        case addon
        case coupon
        case order
        case businessEntity
        case itemFamily
        case item
        case itemPrice
        case priceVariant
        case task
        case other(String)
    }
}

extension Chargebee.Comment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case other(String)
    }
}
