public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var enabled: Bool
        public var currencyCode: String
        public var isBaseCurrency: Bool
        public var forexType: Chargebee.Currency.ForexType?
        public var manualExchangeRate: String?

        public init(id: String, enabled: Bool, currencyCode: String, isBaseCurrency: Bool, forexType: Chargebee.Currency.ForexType? = nil, manualExchangeRate: String? = nil) {
            self.id = id
            self.enabled = enabled
            self.currencyCode = currencyCode
            self.isBaseCurrency = isBaseCurrency
            self.forexType = forexType
            self.manualExchangeRate = manualExchangeRate
        }
    }
}

extension Chargebee.Currency.ForexType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Chargebee.Currency {
    public enum ForexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case auto
        case other(String)
    }
}
