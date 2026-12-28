public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertStatus: Hashable, Sendable, JSON.Coded {
        public var alertId: String
        public var subscriptionId: String
        public var alarmStatus: Chargebee.AlertStatus.AlarmStatus
        public var alarmTriggeredAt: Int64?

        public init(alertId: String, subscriptionId: String, alarmStatus: Chargebee.AlertStatus.AlarmStatus, alarmTriggeredAt: Int64? = nil) {
            self.alertId = alertId
            self.subscriptionId = subscriptionId
            self.alarmStatus = alarmStatus
            self.alarmTriggeredAt = alarmTriggeredAt
        }
    }
}

extension Chargebee.AlertStatus.AlarmStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "within_limit": .withinLimit
            case "in_alarm": .inAlarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .withinLimit: "within_limit"
        case .inAlarm: "in_alarm"
        case .other(let value): value
        }
    }
}

extension Chargebee.AlertStatus {
    public enum AlarmStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case withinLimit
        case inAlarm
        case other(String)
    }
}
