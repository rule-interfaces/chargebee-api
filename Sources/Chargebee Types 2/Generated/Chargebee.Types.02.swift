public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionScheduledChange: Hashable, Sendable, JSON.Coded {
        public var actionType: Chargebee.SubscriptionScheduledChange.ActionType
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var data: String?

        public init(actionType: Chargebee.SubscriptionScheduledChange.ActionType, createdAt: Int64, modifiedAt: Int64, data: String? = nil) {
            self.actionType = actionType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.data = data
        }
    }
}

extension Chargebee.SubscriptionScheduledChange.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "pause": .pause
            case "reactivate": .reactivate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .pause: "pause"
        case .reactivate: "reactivate"
        case .other(let value): value
        }
    }
}

extension Chargebee.SubscriptionScheduledChange {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case pause
        case reactivate
        case other(String)
    }
}
