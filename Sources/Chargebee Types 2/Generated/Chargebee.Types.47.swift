public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var namespace: String
        public var ruleName: String
        public var status: Chargebee.Rule.Status
        public var deleted: Bool
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var ruleOrder: Int32?
        public var conditions: String?
        public var outcome: String?

        public init(
            id: String,
            namespace: String,
            ruleName: String,
            status: Chargebee.Rule.Status,
            deleted: Bool,
            createdAt: Int64,
            modifiedAt: Int64,
            ruleOrder: Int32? = nil,
            conditions: String? = nil,
            outcome: String? = nil
        ) {
            self.id = id
            self.namespace = namespace
            self.ruleName = ruleName
            self.status = status
            self.deleted = deleted
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.ruleOrder = ruleOrder
            self.conditions = conditions
            self.outcome = outcome
        }
    }
}

extension Chargebee.Rule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Chargebee.Rule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}
