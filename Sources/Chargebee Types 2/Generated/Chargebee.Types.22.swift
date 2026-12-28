public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemFamily: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var deleted: Bool
        public var description: String?
        public var status: Chargebee.ItemFamily.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var channel: Chargebee.ItemFamily.Channel?
        public var businessEntityId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            deleted: Bool,
            description: String? = nil,
            status: Chargebee.ItemFamily.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            channel: Chargebee.ItemFamily.Channel? = nil,
            businessEntityId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.deleted = deleted
            self.description = description
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.channel = channel
            self.businessEntityId = businessEntityId
            self.additional = additional
        }
    }
}

extension Chargebee.ItemFamily.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemFamily.Channel {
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

extension Chargebee.ItemFamily {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}

extension Chargebee.ItemFamily {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}
