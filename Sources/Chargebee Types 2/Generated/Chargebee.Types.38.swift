public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pc2MigrationItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var pc2MigrationId: String
        public var pc1Type: Chargebee.Pc2MigrationItem.Pc1Type
        public var isRecurring: Bool
        public var status: Chargebee.Pc2MigrationItem.Status
        public var createdAt: Int64
        public var pc2MigrationItemFamilyId: String?
        public var isShippable: Bool?
        public var isGiftable: Bool?
        public var redirectUrl: String?
        public var enabledForCheckout: Bool?
        public var enabledInPortal: Bool?
        public var giftClaimRedirectUrl: String?
        public var unit: String?
        public var includedInMrr: Bool?
        public var description: String?
        public var metadata: String?

        public init(
            id: String,
            name: String,
            pc2MigrationId: String,
            pc1Type: Chargebee.Pc2MigrationItem.Pc1Type,
            isRecurring: Bool,
            status: Chargebee.Pc2MigrationItem.Status,
            createdAt: Int64,
            pc2MigrationItemFamilyId: String? = nil,
            isShippable: Bool? = nil,
            isGiftable: Bool? = nil,
            redirectUrl: String? = nil,
            enabledForCheckout: Bool? = nil,
            enabledInPortal: Bool? = nil,
            giftClaimRedirectUrl: String? = nil,
            unit: String? = nil,
            includedInMrr: Bool? = nil,
            description: String? = nil,
            metadata: String? = nil
        ) {
            self.id = id
            self.name = name
            self.pc2MigrationId = pc2MigrationId
            self.pc1Type = pc1Type
            self.isRecurring = isRecurring
            self.status = status
            self.createdAt = createdAt
            self.pc2MigrationItemFamilyId = pc2MigrationItemFamilyId
            self.isShippable = isShippable
            self.isGiftable = isGiftable
            self.redirectUrl = redirectUrl
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.unit = unit
            self.includedInMrr = includedInMrr
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Chargebee.Pc2MigrationItem.Pc1Type {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2MigrationItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2MigrationItem {
    public enum Pc1Type: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case other(String)
    }
}

extension Chargebee.Pc2MigrationItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case completed
        case other(String)
    }
}
