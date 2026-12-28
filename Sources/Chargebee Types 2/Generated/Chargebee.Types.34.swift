public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentScheduleScheme: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var numberOfSchedules: Int32
        public var periodUnit: Chargebee.PaymentScheduleScheme.PeriodUnit
        public var createdAt: Int64
        public var name: String?
        public var description: String?
        public var period: Int32?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?

        public init(
            id: String,
            numberOfSchedules: Int32,
            periodUnit: Chargebee.PaymentScheduleScheme.PeriodUnit,
            createdAt: Int64,
            name: String? = nil,
            description: String? = nil,
            period: Int32? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.numberOfSchedules = numberOfSchedules
            self.periodUnit = periodUnit
            self.createdAt = createdAt
            self.name = name
            self.description = description
            self.period = period
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
        }
    }
}

extension Chargebee.PaymentScheduleScheme.PeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentScheduleScheme {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case other(String)
    }
}
