public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedCharge: Hashable, Sendable, JSON.Coded {
        public var charges: [Chargebee.QuotedCharge.Charges]?
        public var invoiceItems: [Chargebee.QuotedCharge.InvoiceItems]?
        public var itemTiers: [Chargebee.QuotedCharge.ItemTiers]?
        public var coupons: [Chargebee.QuotedCharge.Coupons]?
        public var discounts: [Chargebee.QuotedCharge.Discounts]?
        public var couponApplicabilityMappings: [Chargebee.QuotedCharge.CouponApplicabilityMappings]?

        public init(
            charges: [Chargebee.QuotedCharge.Charges]? = nil,
            invoiceItems: [Chargebee.QuotedCharge.InvoiceItems]? = nil,
            itemTiers: [Chargebee.QuotedCharge.ItemTiers]? = nil,
            coupons: [Chargebee.QuotedCharge.Coupons]? = nil,
            discounts: [Chargebee.QuotedCharge.Discounts]? = nil,
            couponApplicabilityMappings: [Chargebee.QuotedCharge.CouponApplicabilityMappings]? = nil
        ) {
            self.charges = charges
            self.invoiceItems = invoiceItems
            self.itemTiers = itemTiers
            self.coupons = coupons
            self.discounts = discounts
            self.couponApplicabilityMappings = couponApplicabilityMappings
        }
    }
}

extension Chargebee.QuotedCharge.Charges.AvalaraSaleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wholesale": .wholesale
            case "retail": .retail
            case "consumed": .consumed
            case "vendor_use": .vendorUse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wholesale: "wholesale"
        case .retail: "retail"
        case .consumed: "consumed"
        case .vendorUse: "vendor_use"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuotedCharge.Charges {
    public enum AvalaraSaleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse
        case other(String)
    }
}

extension Chargebee.QuotedCharge.ItemTiers.PricingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_unit": .perUnit
            case "flat_fee": .flatFee
            case "package": .package
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perUnit: "per_unit"
        case .flatFee: "flat_fee"
        case .package: "package"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuotedCharge.ItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.QuotedCharge.Discounts.TypeValue {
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

extension Chargebee.QuotedCharge.Discounts.ApplyOn {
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

extension Chargebee.QuotedCharge.Discounts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.QuotedCharge.Discounts {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Charges: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var amountInDecimal: String?
        public var description: String?
        public var entityDescription: String?
        public var servicePeriodInDays: Int32?
        public var avalaraSaleType: Chargebee.QuotedCharge.Charges.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?

        public init(
            amount: Int64? = nil,
            amountInDecimal: String? = nil,
            description: String? = nil,
            entityDescription: String? = nil,
            servicePeriodInDays: Int32? = nil,
            avalaraSaleType: Chargebee.QuotedCharge.Charges.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil
        ) {
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.description = description
            self.entityDescription = entityDescription
            self.servicePeriodInDays = servicePeriodInDays
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
        }
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItems: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var description: String?
        public var entityDescription: String?
        public var servicePeriodDays: Int32?

        public init(
            itemPriceId: String,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            description: String? = nil,
            entityDescription: String? = nil,
            servicePeriodDays: Int32? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.description = description
            self.entityDescription = entityDescription
            self.servicePeriodDays = servicePeriodDays
        }
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTiers: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var startingUnit: Int32
        public var price: Int64
        public var index: Int32
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var priceInDecimal: String?
        public var pricingType: Chargebee.QuotedCharge.ItemTiers.PricingType?
        public var packageSize: Int32?

        public init(
            itemPriceId: String,
            startingUnit: Int32,
            price: Int64,
            index: Int32,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            priceInDecimal: String? = nil,
            pricingType: Chargebee.QuotedCharge.ItemTiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.price = price
            self.index = index
            self.endingUnit = endingUnit
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coupons: Hashable, Sendable, JSON.Coded {
        public var couponId: String

        public init(couponId: String) {
            self.couponId = couponId
        }
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.QuotedCharge.Discounts.TypeValue
        public var applyOn: Chargebee.QuotedCharge.Discounts.ApplyOn
        public var createdAt: Int64
        public var couponId: String
        public var index: Int32
        public var invoiceName: String?
        public var description: String?
        public var percentage: Double?
        public var amount: Int64?
        public var quantity: Int32?
        public var currencyCode: String?
        public var itemPriceId: String?

        public init(
            id: String,
            type: Chargebee.QuotedCharge.Discounts.TypeValue,
            applyOn: Chargebee.QuotedCharge.Discounts.ApplyOn,
            createdAt: Int64,
            couponId: String,
            index: Int32,
            invoiceName: String? = nil,
            description: String? = nil,
            percentage: Double? = nil,
            amount: Int64? = nil,
            quantity: Int32? = nil,
            currencyCode: String? = nil,
            itemPriceId: String? = nil
        ) {
            self.id = id
            self.type = type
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
            self.itemPriceId = itemPriceId
        }
    }
}

extension Chargebee.QuotedCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponApplicabilityMappings: Hashable, Sendable, JSON.Coded {
        public var couponId: String?
        public var applicableItemPriceIds: [String]?

        public init(couponId: String? = nil, applicableItemPriceIds: [String]? = nil) {
            self.couponId = couponId
            self.applicableItemPriceIds = applicableItemPriceIds
        }
    }
}
