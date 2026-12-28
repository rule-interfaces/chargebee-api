public import Chargebee_Types
public import Chargebee_Types_1
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ChargebeeContracts5.Coupons {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateForItems: CreateForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Coupons.CreateForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.CreateForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems: HTTP.Interface {}

extension ChargebeeContracts5.Coupons.CreateForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/coupons/create_for_items"
        HTTP.Header.record(ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Coupons.CreateForItems.Request.Create.self)
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems {
    public enum Request {}
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var name: String
        public var applyOn: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ApplyOn
        public var invoiceName: String?
        public var discountType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DiscountType?
        public var discountAmount: Int64?
        public var currencyCode: String?
        public var discountPercentage: Double?
        public var discountQuantity: Int32?
        public var durationType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DurationType?
        public var durationMonth: Int32?
        public var validFrom: Int64?
        public var validTill: Int64?
        public var maxRedemptions: Int32?
        public var invoiceNotes: String?
        public var metaData: Chargebee.Encoded<JSON>?
        public var includedInMrr: Bool?
        public var period: Int32?
        public var periodUnit: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.PeriodUnit?
        public var status: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.Status?
        public var accountingDetail: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.AccountingDetail?
        public var itemConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints?
        public var itemConstraintCriteria: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria?
        public var couponConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String,
            name: String,
            applyOn: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ApplyOn,
            invoiceName: String? = nil,
            discountType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DiscountType? = nil,
            discountAmount: Int64? = nil,
            currencyCode: String? = nil,
            discountPercentage: Double? = nil,
            discountQuantity: Int32? = nil,
            durationType: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DurationType? = nil,
            durationMonth: Int32? = nil,
            validFrom: Int64? = nil,
            validTill: Int64? = nil,
            maxRedemptions: Int32? = nil,
            invoiceNotes: String? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            includedInMrr: Bool? = nil,
            period: Int32? = nil,
            periodUnit: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.PeriodUnit? = nil,
            status: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.Status? = nil,
            accountingDetail: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.AccountingDetail? = nil,
            itemConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints? = nil,
            itemConstraintCriteria: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria? = nil,
            couponConstraints: ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.name = name
            self.applyOn = applyOn
            self.invoiceName = invoiceName
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.currencyCode = currencyCode
            self.discountPercentage = discountPercentage
            self.discountQuantity = discountQuantity
            self.durationType = durationType
            self.durationMonth = durationMonth
            self.validFrom = validFrom
            self.validTill = validTill
            self.maxRedemptions = maxRedemptions
            self.invoiceNotes = invoiceNotes
            self.metaData = metaData
            self.includedInMrr = includedInMrr
            self.period = period
            self.periodUnit = periodUnit
            self.status = status
            self.accountingDetail = accountingDetail
            self.itemConstraints = itemConstraints
            self.itemConstraintCriteria = itemConstraintCriteria
            self.couponConstraints = couponConstraints
            self.additional = additional
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems {
    public enum Reply {}
}

extension ChargebeeContracts5.Coupons.CreateForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DiscountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.Constraint {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints {
    public enum Constraint: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case all
        case specific
        case criteria
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxRedemptions = "max_redemptions"
        case uniqueBy = "unique_by"
        case existingCustomer = "existing_customer"
        case newCustomer = "new_customer"
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    public enum DiscountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    @Form(keys: .snake)
    public struct AccountingDetail: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemConstraints: Hashable, Sendable, Form.Coded {
        public var constraint: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.Constraint]
        public var itemType: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.ItemType]
        public var itemPriceIds: [String]?

        public init(
            constraint: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.Constraint],
            itemType: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraints.ItemType],
            itemPriceIds: [String]? = nil
        ) {
            self.constraint = constraint
            self.itemType = itemType
            self.itemPriceIds = itemPriceIds
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemConstraintCriteria: Hashable, Sendable, Form.Coded {
        public var itemType: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria.ItemType]?
        public var itemFamilyIds: [String]?
        public var currencies: [String]?
        public var itemPricePeriods: [String]?

        public init(
            itemType: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.ItemConstraintCriteria.ItemType]? = nil,
            itemFamilyIds: [String]? = nil,
            currencies: [String]? = nil,
            itemPricePeriods: [String]? = nil
        ) {
            self.itemType = itemType
            self.itemFamilyIds = itemFamilyIds
            self.currencies = currencies
            self.itemPricePeriods = itemPricePeriods
        }
    }
}

extension ChargebeeContracts5.Coupons.CreateForItems.Request.Create {
    @Form(keys: .snake)
    public struct CouponConstraints: Hashable, Sendable, Form.Coded {
        public var entityType: [String]
        public var type: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints.TypeValue]
        public var value: [String]?

        public init(entityType: [String], type: [ChargebeeContracts5.Coupons.CreateForItems.Request.Create.CouponConstraints.TypeValue], value: [String]? = nil) {
            self.entityType = entityType
            self.type = type
            self.value = value
        }
    }
}
