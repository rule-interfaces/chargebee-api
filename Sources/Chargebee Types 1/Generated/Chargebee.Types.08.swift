public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alert: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.Alert.TypeValue
        public var name: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?
        public var meteredFeatureId: String?
        public var currencyCode: String?
        public var unitId: String?
        public var subscriptionId: String?
        public var status: Chargebee.Alert.Status?
        public var meta: String?
        public var threshold: Chargebee.Alert.Threshold?
        public var filterConditions: [Chargebee.Alert.FilterConditions]?

        public init(
            id: String,
            type: Chargebee.Alert.TypeValue,
            name: String,
            createdAt: Int64,
            updatedAt: Int64,
            description: String? = nil,
            meteredFeatureId: String? = nil,
            currencyCode: String? = nil,
            unitId: String? = nil,
            subscriptionId: String? = nil,
            status: Chargebee.Alert.Status? = nil,
            meta: String? = nil,
            threshold: Chargebee.Alert.Threshold? = nil,
            filterConditions: [Chargebee.Alert.FilterConditions]? = nil
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.meteredFeatureId = meteredFeatureId
            self.currencyCode = currencyCode
            self.unitId = unitId
            self.subscriptionId = subscriptionId
            self.status = status
            self.meta = meta
            self.threshold = threshold
            self.filterConditions = filterConditions
        }
    }
}

extension Chargebee.Alert.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage_exceeded": .usageExceeded
            case "spend_exceeded": .spendExceeded
            case "credit_balance_dropped": .creditBalanceDropped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usageExceeded: "usage_exceeded"
        case .spendExceeded: "spend_exceeded"
        case .creditBalanceDropped: "credit_balance_dropped"
        case .other(let value): value
        }
    }
}

extension Chargebee.Alert.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Chargebee.Alert.Threshold.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension Chargebee.Alert.Threshold {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case percentage
        case other(String)
    }
}

extension Chargebee.Alert.FilterConditions.Field {
    public var description: String { rawValue }
}

extension Chargebee.Alert.FilterConditions.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "not_equals": .notEquals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "not_equals"
        case .other(let value): value
        }
    }
}

extension Chargebee.Alert.FilterConditions {
    public enum Field: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case planPriceId = "plan_price_id"
    }
}

extension Chargebee.Alert.FilterConditions {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case other(String)
    }
}

extension Chargebee.Alert {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usageExceeded
        case spendExceeded
        case creditBalanceDropped
        case other(String)
    }
}

extension Chargebee.Alert {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Chargebee.Alert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Threshold: Hashable, Sendable, JSON.Coded {
        public var mode: Chargebee.Alert.Threshold.Mode
        public var value: Double

        public init(mode: Chargebee.Alert.Threshold.Mode, value: Double) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Chargebee.Alert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterConditions: Hashable, Sendable, JSON.Coded {
        public let field: Chargebee.Alert.FilterConditions.Field
        public var `operator`: Chargebee.Alert.FilterConditions.Operator
        public var value: String

        public init(operator: Chargebee.Alert.FilterConditions.Operator, value: String) {
            self.`operator` = `operator`
            self.value = value
            self.field = .planPriceId
        }

        private init(field: Chargebee.Alert.FilterConditions.Field, operator: Chargebee.Alert.FilterConditions.Operator, value: String) {
            self.field = field
            self.`operator` = `operator`
            self.value = value
        }
    }
}
