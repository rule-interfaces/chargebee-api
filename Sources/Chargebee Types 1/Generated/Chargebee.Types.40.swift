public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessEntity: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var status: Chargebee.BusinessEntity.Status
        public var deleted: Bool
        public var createdAt: Int64
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(id: String, name: String, status: Chargebee.BusinessEntity.Status, deleted: Bool, createdAt: Int64, resourceVersion: Int64? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.name = name
            self.status = status
            self.deleted = deleted
            self.createdAt = createdAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.BusinessEntity.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Chargebee.BusinessEntity {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
