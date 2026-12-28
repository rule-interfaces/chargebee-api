public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiteMigrationDetail: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var otherSiteName: String
        public var entityIdAtOtherSite: String
        public var migratedAt: Int64
        public var entityType: Chargebee.SiteMigrationDetail.EntityType
        public var status: Chargebee.SiteMigrationDetail.Status

        public init(
            entityId: String,
            otherSiteName: String,
            entityIdAtOtherSite: String,
            migratedAt: Int64,
            entityType: Chargebee.SiteMigrationDetail.EntityType,
            status: Chargebee.SiteMigrationDetail.Status
        ) {
            self.entityId = entityId
            self.otherSiteName = otherSiteName
            self.entityIdAtOtherSite = entityIdAtOtherSite
            self.migratedAt = migratedAt
            self.entityType = entityType
            self.status = status
        }
    }
}

extension Chargebee.SiteMigrationDetail.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "subscription": .subscription
            case "invoice": .invoice
            case "credit_note": .creditNote
            case "transaction": .transaction
            case "order": .order
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .subscription: "subscription"
        case .invoice: "invoice"
        case .creditNote: "credit_note"
        case .transaction: "transaction"
        case .order: "order"
        case .other(let value): value
        }
    }
}

extension Chargebee.SiteMigrationDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "moved_in": .movedIn
            case "moved_out": .movedOut
            case "moving_out": .movingOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .movedIn: "moved_in"
        case .movedOut: "moved_out"
        case .movingOut: "moving_out"
        case .other(let value): value
        }
    }
}

extension Chargebee.SiteMigrationDetail {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case creditNote
        case transaction
        case order
        case other(String)
    }
}

extension Chargebee.SiteMigrationDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case movedIn
        case movedOut
        case movingOut
        case other(String)
    }
}
