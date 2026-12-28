public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditUnit: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var externalName: String
        public var createdAt: Int64
        public var isUnlimited: Bool
        public var status: Chargebee.CreditUnit.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var createdBy: String?
        public var updatedBy: String?
        public var overdraftAmount: String?

        public init(
            id: String,
            name: String,
            externalName: String,
            createdAt: Int64,
            isUnlimited: Bool,
            status: Chargebee.CreditUnit.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            createdBy: String? = nil,
            updatedBy: String? = nil,
            overdraftAmount: String? = nil
        ) {
            self.id = id
            self.name = name
            self.externalName = externalName
            self.createdAt = createdAt
            self.isUnlimited = isUnlimited
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.overdraftAmount = overdraftAmount
        }
    }
}

extension Chargebee.CreditUnit.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditUnit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}
