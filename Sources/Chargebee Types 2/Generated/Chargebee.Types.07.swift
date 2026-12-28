public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceMigration: Hashable, Sendable, JSON.Coded {
        public var fromSite: String
        public let entityType: Chargebee.ResourceMigration.EntityType
        public var entityId: String
        public var status: Chargebee.ResourceMigration.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var errors: String?

        public init(fromSite: String, entityId: String, status: Chargebee.ResourceMigration.Status, createdAt: Int64, updatedAt: Int64, errors: String? = nil) {
            self.fromSite = fromSite
            self.entityId = entityId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.errors = errors
            self.entityType = .customer
        }

        private init(
            fromSite: String,
            entityType: Chargebee.ResourceMigration.EntityType,
            entityId: String,
            status: Chargebee.ResourceMigration.Status,
            createdAt: Int64,
            updatedAt: Int64,
            errors: String?
        ) {
            self.fromSite = fromSite
            self.entityType = entityType
            self.entityId = entityId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.errors = errors
        }
    }
}

extension Chargebee.ResourceMigration.EntityType {
    public var description: String { rawValue }
}

extension Chargebee.ResourceMigration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "failed": .failed
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Chargebee.ResourceMigration {
    public enum EntityType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customer
    }
}

extension Chargebee.ResourceMigration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case failed
        case succeeded
        case other(String)
    }
}
