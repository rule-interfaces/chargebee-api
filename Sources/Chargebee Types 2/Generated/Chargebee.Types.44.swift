public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItemScheduledChange: Hashable, Sendable, JSON.Coded {
        public var scheduledAt: Int64
        public var changeType: Chargebee.OmnichannelSubscriptionItemScheduledChange.ChangeType
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var id: String?
        public var omnichannelSubscriptionItemId: String?
        public var resourceVersion: Int64?
        public var currentState: Chargebee.OmnichannelSubscriptionItemScheduledChange.CurrentState?
        public var scheduledState: Chargebee.OmnichannelSubscriptionItemScheduledChange.ScheduledState?

        public init(
            scheduledAt: Int64,
            changeType: Chargebee.OmnichannelSubscriptionItemScheduledChange.ChangeType,
            createdAt: Int64,
            modifiedAt: Int64,
            id: String? = nil,
            omnichannelSubscriptionItemId: String? = nil,
            resourceVersion: Int64? = nil,
            currentState: Chargebee.OmnichannelSubscriptionItemScheduledChange.CurrentState? = nil,
            scheduledState: Chargebee.OmnichannelSubscriptionItemScheduledChange.ScheduledState? = nil
        ) {
            self.scheduledAt = scheduledAt
            self.changeType = changeType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.id = id
            self.omnichannelSubscriptionItemId = omnichannelSubscriptionItemId
            self.resourceVersion = resourceVersion
            self.currentState = currentState
            self.scheduledState = scheduledState
        }
    }
}

extension Chargebee.OmnichannelSubscriptionItemScheduledChange.ChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension Chargebee.OmnichannelSubscriptionItemScheduledChange {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case pause
        case other(String)
    }
}

extension Chargebee.OmnichannelSubscriptionItemScheduledChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentState: Hashable, Sendable, JSON.Coded {
        public var itemIdAtSource: String?

        public init(itemIdAtSource: String? = nil) {
            self.itemIdAtSource = itemIdAtSource
        }
    }
}

extension Chargebee.OmnichannelSubscriptionItemScheduledChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledState: Hashable, Sendable, JSON.Coded {
        public var itemIdAtSource: String?

        public init(itemIdAtSource: String? = nil) {
            self.itemIdAtSource = itemIdAtSource
        }
    }
}
