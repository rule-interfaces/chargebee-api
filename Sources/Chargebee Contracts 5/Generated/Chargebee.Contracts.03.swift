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

extension ChargebeeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Coupons: Coupons.Interface, Sendable {
        public protocol Interface {
            var copy: ChargebeeContracts5.Coupons.Copy { get }
            var createForItems: ChargebeeContracts5.Coupons.CreateForItems { get }
            func list(
                _ query: ChargebeeContracts5.Coupons.Request.ListQuery,
                _ headers: ChargebeeContracts5.Coupons.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.List
            func updateForItems(
                couponId: String,
                _ headers: ChargebeeContracts5.Coupons.Request.UpdateForItemsHeaders,
                _ request: ChargebeeContracts5.Coupons.Request.UpdateForItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.UpdateForItems
            func unarchive(couponId: String, _ headers: ChargebeeContracts5.Coupons.Request.UnarchiveHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Unarchive
            func delete(couponId: String, _ headers: ChargebeeContracts5.Coupons.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Delete
            func get(couponId: String, _ headers: ChargebeeContracts5.Coupons.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Reply.Get
        }
    }
}

extension ChargebeeContracts5.Coupons: HTTP.Interface {}

extension ChargebeeContracts5.Coupons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/coupons"
        HTTP.Query.form(ChargebeeContracts5.Coupons.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts5.Coupons.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts5.Coupons.UpdateForItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/coupons"
        \.couponId
        "update_for_items"
        HTTP.Header.record(ChargebeeContracts5.Coupons.Request.UpdateForItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Coupons.Request.UpdateForItems.self)
    }
}

extension ChargebeeContracts5.Coupons.Unarchive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/coupons"
        \.couponId
        "unarchive"
        HTTP.Header.record(ChargebeeContracts5.Coupons.Request.UnarchiveHeaders.self)
    }
}

extension ChargebeeContracts5.Coupons.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/coupons"
        \.couponId
        "delete"
        HTTP.Header.record(ChargebeeContracts5.Coupons.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts5.Coupons.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/coupons"
        \.couponId
        HTTP.Header.record(ChargebeeContracts5.Coupons.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts5.Coupons {
    public enum Request {}
}

extension ChargebeeContracts5.Coupons.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts5.Coupons.Request.ListQuery.Id?
        public var name: ChargebeeContracts5.Coupons.Request.ListQuery.Name?
        public var discountType: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType?
        public var durationType: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType?
        public var status: ChargebeeContracts5.Coupons.Request.ListQuery.Status?
        public var applyOn: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn?
        public var createdAt: ChargebeeContracts5.Coupons.Request.ListQuery.CreatedAt?
        public var updatedAt: ChargebeeContracts5.Coupons.Request.ListQuery.UpdatedAt?
        public var sortBy: ChargebeeContracts5.Coupons.Request.ListQuery.SortBy?
        public var currencyCode: ChargebeeContracts5.Coupons.Request.ListQuery.CurrencyCode?
        public var applicableItemPriceIds: ChargebeeContracts5.Coupons.Request.ListQuery.ApplicableItemPriceIds?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts5.Coupons.Request.ListQuery.Id? = nil,
            name: ChargebeeContracts5.Coupons.Request.ListQuery.Name? = nil,
            discountType: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType? = nil,
            durationType: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType? = nil,
            status: ChargebeeContracts5.Coupons.Request.ListQuery.Status? = nil,
            applyOn: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn? = nil,
            createdAt: ChargebeeContracts5.Coupons.Request.ListQuery.CreatedAt? = nil,
            updatedAt: ChargebeeContracts5.Coupons.Request.ListQuery.UpdatedAt? = nil,
            sortBy: ChargebeeContracts5.Coupons.Request.ListQuery.SortBy? = nil,
            currencyCode: ChargebeeContracts5.Coupons.Request.ListQuery.CurrencyCode? = nil,
            applicableItemPriceIds: ChargebeeContracts5.Coupons.Request.ListQuery.ApplicableItemPriceIds? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.name = name
            self.discountType = discountType
            self.durationType = durationType
            self.status = status
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sortBy = sortBy
            self.currencyCode = currencyCode
            self.applicableItemPriceIds = applicableItemPriceIds
        }
    }
}

extension ChargebeeContracts5.Coupons.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts5.Coupons.Request {
    public struct UpdateForItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts5.Coupons.Request {
    @Form(keys: .snake)
    public struct UpdateForItems: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var invoiceName: String?
        public var discountType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DiscountType?
        public var discountAmount: Int64?
        public var currencyCode: String?
        public var discountPercentage: Double?
        public var discountQuantity: Int32?
        public var applyOn: ChargebeeContracts5.Coupons.Request.UpdateForItems.ApplyOn?
        public var durationType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DurationType?
        public var durationMonth: Int32?
        public var validFrom: Int64?
        public var validTill: Int64?
        public var maxRedemptions: Int32?
        public var invoiceNotes: String?
        public var metaData: Chargebee.Encoded<JSON>?
        public var includedInMrr: Bool?
        public var period: Int32?
        public var periodUnit: ChargebeeContracts5.Coupons.Request.UpdateForItems.PeriodUnit?
        public var accountingDetail: ChargebeeContracts5.Coupons.Request.UpdateForItems.AccountingDetail?
        public var itemConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints?
        public var itemConstraintCriteria: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria?
        public var couponConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints?
        @Remaining
        public var additional: [String: String]

        public init(
            name: String? = nil,
            invoiceName: String? = nil,
            discountType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DiscountType? = nil,
            discountAmount: Int64? = nil,
            currencyCode: String? = nil,
            discountPercentage: Double? = nil,
            discountQuantity: Int32? = nil,
            applyOn: ChargebeeContracts5.Coupons.Request.UpdateForItems.ApplyOn? = nil,
            durationType: ChargebeeContracts5.Coupons.Request.UpdateForItems.DurationType? = nil,
            durationMonth: Int32? = nil,
            validFrom: Int64? = nil,
            validTill: Int64? = nil,
            maxRedemptions: Int32? = nil,
            invoiceNotes: String? = nil,
            metaData: Chargebee.Encoded<JSON>? = nil,
            includedInMrr: Bool? = nil,
            period: Int32? = nil,
            periodUnit: ChargebeeContracts5.Coupons.Request.UpdateForItems.PeriodUnit? = nil,
            accountingDetail: ChargebeeContracts5.Coupons.Request.UpdateForItems.AccountingDetail? = nil,
            itemConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints? = nil,
            itemConstraintCriteria: ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria? = nil,
            couponConstraints: ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints? = nil,
            additional: [String: String] = [:]
        ) {
            self.name = name
            self.invoiceName = invoiceName
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.currencyCode = currencyCode
            self.discountPercentage = discountPercentage
            self.discountQuantity = discountQuantity
            self.applyOn = applyOn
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
            self.accountingDetail = accountingDetail
            self.itemConstraints = itemConstraints
            self.itemConstraintCriteria = itemConstraintCriteria
            self.couponConstraints = couponConstraints
            self.additional = additional
        }
    }
}

extension ChargebeeContracts5.Coupons.Request {
    public struct UnarchiveHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts5.Coupons.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts5.Coupons.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts5.Coupons {
    public enum Reply {}
}

extension ChargebeeContracts5.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts5.Coupons.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts5.Coupons.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts5.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateForItems: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unarchive: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.DurationType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case archived
        case deleted
        case future
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct DiscountType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.Is?
        public var isNot: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.IsNot?
        public var `in`: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.In?
        public var notIn: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.NotIn?

        public init(
            is: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.Is? = nil,
            isNot: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.IsNot? = nil,
            in: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.In? = nil,
            notIn: ChargebeeContracts5.Coupons.Request.ListQuery.DiscountType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct DurationType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.Is?
        public var isNot: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.IsNot?
        public var `in`: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.In?
        public var notIn: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.NotIn?

        public init(
            is: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.Is? = nil,
            isNot: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.IsNot? = nil,
            in: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.In? = nil,
            notIn: ChargebeeContracts5.Coupons.Request.ListQuery.DurationType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Coupons.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts5.Coupons.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts5.Coupons.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts5.Coupons.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Coupons.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts5.Coupons.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts5.Coupons.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts5.Coupons.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct ApplyOn: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.Is?
        public var isNot: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.IsNot?
        public var `in`: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.In?
        public var notIn: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.NotIn?

        public init(
            is: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.Is? = nil,
            isNot: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.IsNot? = nil,
            in: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.In? = nil,
            notIn: ChargebeeContracts5.Coupons.Request.ListQuery.ApplyOn.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: String?
        public var desc: String?
        @Remaining
        public var additional: [String: String]

        public init(asc: String? = nil, desc: String? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct CurrencyCode: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListQuery {
    @Form(keys: .snake)
    public struct ApplicableItemPriceIds: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.ListHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts5.Coupons.Request.ListHeaders {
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
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts5.Coupons.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon

        public init(coupon: Chargebee.Coupon) {
            self.coupon = coupon
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItemsHeaders {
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

extension ChargebeeContracts5.Coupons.Request.UpdateForItemsHeaders {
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

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.DiscountType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.Constraint {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints {
    public enum Constraint: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case all
        case specific
        case criteria
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case maxRedemptions = "max_redemptions"
        case uniqueBy = "unique_by"
        case existingCustomer = "existing_customer"
        case newCustomer = "new_customer"
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    public enum DiscountType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fixedAmount = "fixed_amount"
        case percentage
        case offerQuantity = "offer_quantity"
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case eachSpecifiedItem = "each_specified_item"
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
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

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct ItemConstraints: Hashable, Sendable, Form.Coded {
        public var constraint: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.Constraint]
        public var itemType: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.ItemType]
        public var itemPriceIds: [String]?

        public init(
            constraint: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.Constraint],
            itemType: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraints.ItemType],
            itemPriceIds: [String]? = nil
        ) {
            self.constraint = constraint
            self.itemType = itemType
            self.itemPriceIds = itemPriceIds
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct ItemConstraintCriteria: Hashable, Sendable, Form.Coded {
        public var itemType: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria.ItemType]?
        public var itemFamilyIds: [String]?
        public var currencies: [String]?
        public var itemPricePeriods: [String]?

        public init(
            itemType: [ChargebeeContracts5.Coupons.Request.UpdateForItems.ItemConstraintCriteria.ItemType]? = nil,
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

extension ChargebeeContracts5.Coupons.Request.UpdateForItems {
    @Form(keys: .snake)
    public struct CouponConstraints: Hashable, Sendable, Form.Coded {
        public var entityType: [String]
        public var type: [ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints.TypeValue]
        public var value: [String]?

        public init(entityType: [String], type: [ChargebeeContracts5.Coupons.Request.UpdateForItems.CouponConstraints.TypeValue], value: [String]? = nil) {
            self.entityType = entityType
            self.type = type
            self.value = value
        }
    }
}

extension ChargebeeContracts5.Coupons.Request.UnarchiveHeaders {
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

extension ChargebeeContracts5.Coupons.Request.UnarchiveHeaders {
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

extension ChargebeeContracts5.Coupons.Request.DeleteHeaders {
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

extension ChargebeeContracts5.Coupons.Request.DeleteHeaders {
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

extension ChargebeeContracts5.Coupons.Request.GetHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts5.Coupons.Request.GetHeaders {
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
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}
