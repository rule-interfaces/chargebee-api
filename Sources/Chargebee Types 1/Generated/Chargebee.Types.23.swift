public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coupon: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var discountType: Chargebee.Coupon.DiscountType
        public var durationType: Chargebee.Coupon.DurationType
        public var applyOn: Chargebee.Coupon.ApplyOn
        public var createdAt: Int64
        public var deleted: Bool
        public var invoiceName: String?
        public var discountPercentage: Double?
        public var discountAmount: Int64?
        public var discountQuantity: Int32?
        public var currencyCode: String?
        public var validFrom: Int64?
        public var validTill: Int64?
        public var maxRedemptions: Int32?
        public var status: Chargebee.Coupon.Status?
        public var archivedAt: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var period: Int32?
        public var periodUnit: Chargebee.Coupon.PeriodUnit?
        public var redemptions: Int32?
        public var invoiceNotes: String?
        public var metaData: JSON?
        public var itemConstraints: [Chargebee.Coupon.ItemConstraints]?
        public var itemConstraintCriteria: [Chargebee.Coupon.ItemConstraintCriteria]?
        public var accountingDetail: Chargebee.Coupon.AccountingDetail?
        public var couponConstraints: [Chargebee.Coupon.CouponConstraints]?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            name: String,
            discountType: Chargebee.Coupon.DiscountType,
            durationType: Chargebee.Coupon.DurationType,
            applyOn: Chargebee.Coupon.ApplyOn,
            createdAt: Int64,
            deleted: Bool,
            invoiceName: String? = nil,
            discountPercentage: Double? = nil,
            discountAmount: Int64? = nil,
            discountQuantity: Int32? = nil,
            currencyCode: String? = nil,
            validFrom: Int64? = nil,
            validTill: Int64? = nil,
            maxRedemptions: Int32? = nil,
            status: Chargebee.Coupon.Status? = nil,
            archivedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.Coupon.PeriodUnit? = nil,
            redemptions: Int32? = nil,
            invoiceNotes: String? = nil,
            metaData: JSON? = nil,
            itemConstraints: [Chargebee.Coupon.ItemConstraints]? = nil,
            itemConstraintCriteria: [Chargebee.Coupon.ItemConstraintCriteria]? = nil,
            accountingDetail: Chargebee.Coupon.AccountingDetail? = nil,
            couponConstraints: [Chargebee.Coupon.CouponConstraints]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.discountType = discountType
            self.durationType = durationType
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.deleted = deleted
            self.invoiceName = invoiceName
            self.discountPercentage = discountPercentage
            self.discountAmount = discountAmount
            self.discountQuantity = discountQuantity
            self.currencyCode = currencyCode
            self.validFrom = validFrom
            self.validTill = validTill
            self.maxRedemptions = maxRedemptions
            self.status = status
            self.archivedAt = archivedAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.period = period
            self.periodUnit = periodUnit
            self.redemptions = redemptions
            self.invoiceNotes = invoiceNotes
            self.metaData = metaData
            self.itemConstraints = itemConstraints
            self.itemConstraintCriteria = itemConstraintCriteria
            self.accountingDetail = accountingDetail
            self.couponConstraints = couponConstraints
            self.additional = additional
        }
    }
}

extension Chargebee.Coupon.DiscountType {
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

extension Chargebee.Coupon.DurationType {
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

extension Chargebee.Coupon.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "archived": .archived
            case "deleted": .deleted
            case "future": .future
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .archived: "archived"
        case .deleted: "deleted"
        case .future: "future"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.ApplyOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice_amount": .invoiceAmount
            case "each_specified_item": .eachSpecifiedItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceAmount: "invoice_amount"
        case .eachSpecifiedItem: "each_specified_item"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.PeriodUnit {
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

extension Chargebee.Coupon.ItemConstraints.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.ItemConstraints.Constraint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "all": .all
            case "specific": .specific
            case "criteria": .criteria
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .all: "all"
        case .specific: "specific"
        case .criteria: "criteria"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.ItemConstraints {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Coupon.ItemConstraints {
    public enum Constraint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case all
        case specific
        case criteria
        case other(String)
    }
}

extension Chargebee.Coupon.ItemConstraintCriteria.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.ItemConstraintCriteria {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Coupon.CouponConstraints.EntityType {
    public var description: String { rawValue }
}

extension Chargebee.Coupon.CouponConstraints.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_redemptions": .maxRedemptions
            case "unique_by": .uniqueBy
            case "existing_customer": .existingCustomer
            case "new_customer": .newCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxRedemptions: "max_redemptions"
        case .uniqueBy: "unique_by"
        case .existingCustomer: "existing_customer"
        case .newCustomer: "new_customer"
        case .other(let value): value
        }
    }
}

extension Chargebee.Coupon.CouponConstraints {
    public enum EntityType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customer
    }
}

extension Chargebee.Coupon.CouponConstraints {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxRedemptions
        case uniqueBy
        case existingCustomer
        case newCustomer
        case other(String)
    }
}

extension Chargebee.Coupon {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.Coupon {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.Coupon {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
        case other(String)
    }
}

extension Chargebee.Coupon {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case eachSpecifiedItem
        case other(String)
    }
}

extension Chargebee.Coupon {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Coupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemConstraints: Hashable, Sendable, JSON.Coded {
        public var itemType: Chargebee.Coupon.ItemConstraints.ItemType
        public var constraint: Chargebee.Coupon.ItemConstraints.Constraint
        public var itemPriceIds: [JSON]?

        public init(itemType: Chargebee.Coupon.ItemConstraints.ItemType, constraint: Chargebee.Coupon.ItemConstraints.Constraint, itemPriceIds: [JSON]? = nil) {
            self.itemType = itemType
            self.constraint = constraint
            self.itemPriceIds = itemPriceIds
        }
    }
}

extension Chargebee.Coupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemConstraintCriteria: Hashable, Sendable, JSON.Coded {
        public var itemType: Chargebee.Coupon.ItemConstraintCriteria.ItemType
        public var currencies: [JSON]?
        public var itemFamilyIds: [JSON]?
        public var itemPricePeriods: [JSON]?

        public init(itemType: Chargebee.Coupon.ItemConstraintCriteria.ItemType, currencies: [JSON]? = nil, itemFamilyIds: [JSON]? = nil, itemPricePeriods: [JSON]? = nil) {
            self.itemType = itemType
            self.currencies = currencies
            self.itemFamilyIds = itemFamilyIds
            self.itemPricePeriods = itemPricePeriods
        }
    }
}

extension Chargebee.Coupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountingDetail: Hashable, Sendable, JSON.Coded {
        public var sku: String?
        public var accountingCode: String?
        public var accountingCategory1: String?
        public var accountingCategory2: String?
        public var accountingCategory3: String?
        public var accountingCategory4: String?

        public init(
            sku: String? = nil,
            accountingCode: String? = nil,
            accountingCategory1: String? = nil,
            accountingCategory2: String? = nil,
            accountingCategory3: String? = nil,
            accountingCategory4: String? = nil
        ) {
            self.sku = sku
            self.accountingCode = accountingCode
            self.accountingCategory1 = accountingCategory1
            self.accountingCategory2 = accountingCategory2
            self.accountingCategory3 = accountingCategory3
            self.accountingCategory4 = accountingCategory4
        }
    }
}

extension Chargebee.Coupon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponConstraints: Hashable, Sendable, JSON.Coded {
        public let entityType: Chargebee.Coupon.CouponConstraints.EntityType
        public var type: Chargebee.Coupon.CouponConstraints.TypeValue
        public var value: String?

        public init(type: Chargebee.Coupon.CouponConstraints.TypeValue, value: String? = nil) {
            self.type = type
            self.value = value
            self.entityType = .customer
        }

        private init(entityType: Chargebee.Coupon.CouponConstraints.EntityType, type: Chargebee.Coupon.CouponConstraints.TypeValue, value: String?) {
            self.entityType = entityType
            self.type = type
            self.value = value
        }
    }
}
