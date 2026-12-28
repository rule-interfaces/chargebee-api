public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.Discount.TypeValue
        public var durationType: Chargebee.Discount.DurationType
        public var includedInMrr: Bool
        public var applyOn: Chargebee.Discount.ApplyOn
        public var createdAt: Int64
        public var couponId: String
        public var index: Int32
        public var invoiceName: String?
        public var description: String?
        public var percentage: Double?
        public var amount: Int64?
        public var quantity: Int32?
        public var currencyCode: String?
        public var period: Int32?
        public var periodUnit: Chargebee.Discount.PeriodUnit?
        public var itemPriceId: String?
        public var applyTill: Int64?
        public var appliedCount: Int32?

        public init(
            id: String,
            type: Chargebee.Discount.TypeValue,
            durationType: Chargebee.Discount.DurationType,
            includedInMrr: Bool,
            applyOn: Chargebee.Discount.ApplyOn,
            createdAt: Int64,
            couponId: String,
            index: Int32,
            invoiceName: String? = nil,
            description: String? = nil,
            percentage: Double? = nil,
            amount: Int64? = nil,
            quantity: Int32? = nil,
            currencyCode: String? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.Discount.PeriodUnit? = nil,
            itemPriceId: String? = nil,
            applyTill: Int64? = nil,
            appliedCount: Int32? = nil
        ) {
            self.id = id
            self.type = type
            self.durationType = durationType
            self.includedInMrr = includedInMrr
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.couponId = couponId
            self.index = index
            self.invoiceName = invoiceName
            self.description = description
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.currencyCode = currencyCode
            self.period = period
            self.periodUnit = periodUnit
            self.itemPriceId = itemPriceId
            self.applyTill = applyTill
            self.appliedCount = appliedCount
        }
    }
}

extension Chargebee.Discount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_amount": .fixedAmount
            case "percentage": .percentage
            case "offer_quantity": .offerQuantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "fixed_amount"
        case .percentage: "percentage"
        case .offerQuantity: "offer_quantity"
        case .other(let value): value
        }
    }
}

extension Chargebee.Discount.DurationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_time": .oneTime
            case "forever": .forever
            case "limited_period": .limitedPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "one_time"
        case .forever: "forever"
        case .limitedPeriod: "limited_period"
        case .other(let value): value
        }
    }
}

extension Chargebee.Discount.PeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Chargebee.Discount.ApplyOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice_amount": .invoiceAmount
            case "specific_item_price": .specificItemPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceAmount: "invoice_amount"
        case .specificItemPrice: "specific_item_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Discount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.Discount {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.Discount {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Discount {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}
