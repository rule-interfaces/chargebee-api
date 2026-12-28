public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pc2MigrationItemFamily: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var pc2MigrationId: String
        public var isDefault: Bool
        public var status: Chargebee.Pc2MigrationItemFamily.Status
        public var createdAt: Int64
        public var description: String?
        public var metadata: String?

        public init(
            id: String,
            name: String,
            pc2MigrationId: String,
            isDefault: Bool,
            status: Chargebee.Pc2MigrationItemFamily.Status,
            createdAt: Int64,
            description: String? = nil,
            metadata: String? = nil
        ) {
            self.id = id
            self.name = name
            self.pc2MigrationId = pc2MigrationId
            self.isDefault = isDefault
            self.status = status
            self.createdAt = createdAt
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Chargebee.Pc2MigrationItemFamily.Status {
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

extension Chargebee.Pc2MigrationItemFamily {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case completed
        case other(String)
    }
}
