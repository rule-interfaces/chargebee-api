public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrySegment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var enabled: Bool
        public var name: String?
        public var retryType: Chargebee.RetrySegment.RetryType?
        public var priority: Int32?
        public var criteria: JSON?
        public var retrySettings: JSON?

        public init(id: String, enabled: Bool, name: String? = nil, retryType: Chargebee.RetrySegment.RetryType? = nil, priority: Int32? = nil, criteria: JSON? = nil, retrySettings: JSON? = nil) {
            self.id = id
            self.enabled = enabled
            self.name = name
            self.retryType = retryType
            self.priority = priority
            self.criteria = criteria
            self.retrySettings = retrySettings
        }
    }
}

extension Chargebee.RetrySegment.RetryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_collect": .autoCollect
            case "offline": .offline
            case "direct_debit": .directDebit
            case "real_time_payments": .realTimePayments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoCollect: "auto_collect"
        case .offline: "offline"
        case .directDebit: "direct_debit"
        case .realTimePayments: "real_time_payments"
        case .other(let value): value
        }
    }
}

extension Chargebee.RetrySegment {
    public enum RetryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoCollect
        case offline
        case directDebit
        case realTimePayments
        case other(String)
    }
}
