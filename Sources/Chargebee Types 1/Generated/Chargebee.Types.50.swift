public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessRuleset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var active: Bool
        public var executeMode: Chargebee.BusinessRuleset.ExecuteMode
        public var updatedAt: Int64
        public var createdBy: String
        public var createdAt: Int64
        public var description: String?
        public var updatedBy: String?
        public var rules: [JSON]?
        public var resourceVersion: Int64?

        public init(
            id: String,
            name: String,
            active: Bool,
            executeMode: Chargebee.BusinessRuleset.ExecuteMode,
            updatedAt: Int64,
            createdBy: String,
            createdAt: Int64,
            description: String? = nil,
            updatedBy: String? = nil,
            rules: [JSON]? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.active = active
            self.executeMode = executeMode
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.description = description
            self.updatedBy = updatedBy
            self.rules = rules
            self.resourceVersion = resourceVersion
        }
    }
}

extension Chargebee.BusinessRuleset.ExecuteMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop_on_first_true": .stopOnFirstTrue
            case "stop_on_first_false": .stopOnFirstFalse
            case "execute_all": .executeAll
            case "execute_all_true": .executeAllTrue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopOnFirstTrue: "stop_on_first_true"
        case .stopOnFirstFalse: "stop_on_first_false"
        case .executeAll: "execute_all"
        case .executeAllTrue: "execute_all_true"
        case .other(let value): value
        }
    }
}

extension Chargebee.BusinessRuleset {
    public enum ExecuteMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopOnFirstTrue
        case stopOnFirstFalse
        case executeAll
        case executeAllTrue
        case other(String)
    }
}
