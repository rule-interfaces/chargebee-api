public import Chargebee_Types
public import Chargebee_Types_1
public import Chargebee_Types_2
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

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ItemPrices: ItemPrices.Interface, Sendable {
        public protocol Interface {
            var applicableItemPrices: ChargebeeContracts6.ItemPrices.ApplicableItemPrices { get }
            var applicableItems: ChargebeeContracts6.ItemPrices.ApplicableItems { get }
            func get(itemPriceId: String, _ headers: ChargebeeContracts6.ItemPrices.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Get
            func update(
                itemPriceId: String,
                _ headers: ChargebeeContracts6.ItemPrices.Request.UpdateHeaders,
                _ request: ChargebeeContracts6.ItemPrices.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Update
            func delete(itemPriceId: String, _ headers: ChargebeeContracts6.ItemPrices.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Delete
            func list(
                _ query: ChargebeeContracts6.ItemPrices.Request.ListQuery,
                _ headers: ChargebeeContracts6.ItemPrices.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.List
            func create(
                _ headers: ChargebeeContracts6.ItemPrices.Request.CreateHeaders,
                _ request: ChargebeeContracts6.ItemPrices.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Create
            func differentialPrices(
                itemPriceId: String,
                _ headers: ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders,
                _ request: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.DifferentialPrices
        }
    }
}

extension ChargebeeContracts6.ItemPrices: HTTP.Interface {}

extension ChargebeeContracts6.ItemPrices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/item_prices"
        \.itemPriceId
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts6.ItemPrices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/item_prices"
        \.itemPriceId
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.ItemPrices.Request.Update.self)
    }
}

extension ChargebeeContracts6.ItemPrices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/item_prices"
        \.itemPriceId
        "delete"
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts6.ItemPrices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/item_prices"
        HTTP.Query.form(ChargebeeContracts6.ItemPrices.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.ItemPrices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/item_prices"
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.ItemPrices.Request.Create.self)
    }
}

extension ChargebeeContracts6.ItemPrices.DifferentialPrices: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/item_prices"
        \.itemPriceId
        "differential_prices"
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.self)
    }
}

extension ChargebeeContracts6.ItemPrices {
    public enum Request {}
}

extension ChargebeeContracts6.ItemPrices.Request {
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

extension ChargebeeContracts6.ItemPrices.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts6.ItemPrices.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var description: String?
        public var prorationType: ChargebeeContracts6.ItemPrices.Request.Update.ProrationType?
        public var priceVariantId: String?
        public var status: ChargebeeContracts6.ItemPrices.Request.Update.Status?
        public var externalName: String?
        public var usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Update.UsageAccumulationResetFrequency?
        public var currencyCode: String?
        public var invoiceNotes: String?
        public var isTaxable: Bool?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var metadata: Chargebee.Encoded<JSON>?
        public var pricingModel: ChargebeeContracts6.ItemPrices.Request.Update.PricingModel?
        public var price: Int64?
        public var priceInDecimal: String?
        public var periodUnit: ChargebeeContracts6.ItemPrices.Request.Update.PeriodUnit?
        public var period: Int32?
        public var trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.TrialPeriodUnit?
        public var trialPeriod: Int32?
        public var shippingPeriod: Int32?
        public var shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.ShippingPeriodUnit?
        public var billingCycles: Int32?
        public var trialEndAction: ChargebeeContracts6.ItemPrices.Request.Update.TrialEndAction?
        public var showDescriptionInInvoices: Bool?
        public var showDescriptionInQuotes: Bool?
        public var taxDetail: ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail?
        public var accountingDetail: ChargebeeContracts6.ItemPrices.Request.Update.AccountingDetail?
        public var tiers: ChargebeeContracts6.ItemPrices.Request.Update.Tiers?
        public var taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Update.TaxProvidersFields?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            name: String? = nil,
            description: String? = nil,
            prorationType: ChargebeeContracts6.ItemPrices.Request.Update.ProrationType? = nil,
            priceVariantId: String? = nil,
            status: ChargebeeContracts6.ItemPrices.Request.Update.Status? = nil,
            externalName: String? = nil,
            usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Update.UsageAccumulationResetFrequency? = nil,
            currencyCode: String? = nil,
            invoiceNotes: String? = nil,
            isTaxable: Bool? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            metadata: Chargebee.Encoded<JSON>? = nil,
            pricingModel: ChargebeeContracts6.ItemPrices.Request.Update.PricingModel? = nil,
            price: Int64? = nil,
            priceInDecimal: String? = nil,
            periodUnit: ChargebeeContracts6.ItemPrices.Request.Update.PeriodUnit? = nil,
            period: Int32? = nil,
            trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.TrialPeriodUnit? = nil,
            trialPeriod: Int32? = nil,
            shippingPeriod: Int32? = nil,
            shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Update.ShippingPeriodUnit? = nil,
            billingCycles: Int32? = nil,
            trialEndAction: ChargebeeContracts6.ItemPrices.Request.Update.TrialEndAction? = nil,
            showDescriptionInInvoices: Bool? = nil,
            showDescriptionInQuotes: Bool? = nil,
            taxDetail: ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail? = nil,
            accountingDetail: ChargebeeContracts6.ItemPrices.Request.Update.AccountingDetail? = nil,
            tiers: ChargebeeContracts6.ItemPrices.Request.Update.Tiers? = nil,
            taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Update.TaxProvidersFields? = nil,
            additional: [String: String] = [:]
        ) {
            self.name = name
            self.description = description
            self.prorationType = prorationType
            self.priceVariantId = priceVariantId
            self.status = status
            self.externalName = externalName
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
            self.currencyCode = currencyCode
            self.invoiceNotes = invoiceNotes
            self.isTaxable = isTaxable
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.metadata = metadata
            self.pricingModel = pricingModel
            self.price = price
            self.priceInDecimal = priceInDecimal
            self.periodUnit = periodUnit
            self.period = period
            self.trialPeriodUnit = trialPeriodUnit
            self.trialPeriod = trialPeriod
            self.shippingPeriod = shippingPeriod
            self.shippingPeriodUnit = shippingPeriodUnit
            self.billingCycles = billingCycles
            self.trialEndAction = trialEndAction
            self.showDescriptionInInvoices = showDescriptionInInvoices
            self.showDescriptionInQuotes = showDescriptionInQuotes
            self.taxDetail = taxDetail
            self.accountingDetail = accountingDetail
            self.tiers = tiers
            self.taxProvidersFields = taxProvidersFields
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request {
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

extension ChargebeeContracts6.ItemPrices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts6.ItemPrices.Request.ListQuery.Id?
        public var name: ChargebeeContracts6.ItemPrices.Request.ListQuery.Name?
        public var pricingModel: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel?
        public var itemId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemId?
        public var itemFamilyId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemFamilyId?
        public var itemType: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType?
        public var currencyCode: ChargebeeContracts6.ItemPrices.Request.ListQuery.CurrencyCode?
        public var priceVariantId: ChargebeeContracts6.ItemPrices.Request.ListQuery.PriceVariantId?
        public var trialPeriod: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriod?
        public var trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit?
        public var status: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status?
        public var updatedAt: ChargebeeContracts6.ItemPrices.Request.ListQuery.UpdatedAt?
        public var businessEntityId: ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources?
        public var periodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit?
        public var period: ChargebeeContracts6.ItemPrices.Request.ListQuery.Period?
        public var channel: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel?
        public var sortBy: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts6.ItemPrices.Request.ListQuery.Id? = nil,
            name: ChargebeeContracts6.ItemPrices.Request.ListQuery.Name? = nil,
            pricingModel: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel? = nil,
            itemId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemId? = nil,
            itemFamilyId: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemFamilyId? = nil,
            itemType: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType? = nil,
            currencyCode: ChargebeeContracts6.ItemPrices.Request.ListQuery.CurrencyCode? = nil,
            priceVariantId: ChargebeeContracts6.ItemPrices.Request.ListQuery.PriceVariantId? = nil,
            trialPeriod: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriod? = nil,
            trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit? = nil,
            status: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status? = nil,
            updatedAt: ChargebeeContracts6.ItemPrices.Request.ListQuery.UpdatedAt? = nil,
            businessEntityId: ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources? = nil,
            periodUnit: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit? = nil,
            period: ChargebeeContracts6.ItemPrices.Request.ListQuery.Period? = nil,
            channel: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel? = nil,
            sortBy: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.name = name
            self.pricingModel = pricingModel
            self.itemId = itemId
            self.itemFamilyId = itemFamilyId
            self.itemType = itemType
            self.currencyCode = currencyCode
            self.priceVariantId = priceVariantId
            self.trialPeriod = trialPeriod
            self.trialPeriodUnit = trialPeriodUnit
            self.status = status
            self.updatedAt = updatedAt
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.periodUnit = periodUnit
            self.period = period
            self.channel = channel
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request {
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

extension ChargebeeContracts6.ItemPrices.Request {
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

extension ChargebeeContracts6.ItemPrices.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var name: String
        public var itemId: String
        public var description: String?
        public var invoiceNotes: String?
        public var prorationType: ChargebeeContracts6.ItemPrices.Request.Create.ProrationType?
        public var externalName: String?
        public var currencyCode: String?
        public var priceVariantId: String?
        public var isTaxable: Bool?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var metadata: Chargebee.Encoded<JSON>?
        public var showDescriptionInInvoices: Bool?
        public var showDescriptionInQuotes: Bool?
        public var usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Create.UsageAccumulationResetFrequency?
        public var businessEntityId: String?
        public var pricingModel: ChargebeeContracts6.ItemPrices.Request.Create.PricingModel?
        public var price: Int64?
        public var priceInDecimal: String?
        public var periodUnit: ChargebeeContracts6.ItemPrices.Request.Create.PeriodUnit?
        public var period: Int32?
        public var trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.TrialPeriodUnit?
        public var trialPeriod: Int32?
        public var shippingPeriod: Int32?
        public var shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.ShippingPeriodUnit?
        public var billingCycles: Int32?
        public var trialEndAction: ChargebeeContracts6.ItemPrices.Request.Create.TrialEndAction?
        public var taxDetail: ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail?
        public var accountingDetail: ChargebeeContracts6.ItemPrices.Request.Create.AccountingDetail?
        public var tiers: ChargebeeContracts6.ItemPrices.Request.Create.Tiers?
        public var taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Create.TaxProvidersFields?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            id: String,
            name: String,
            itemId: String,
            description: String? = nil,
            invoiceNotes: String? = nil,
            prorationType: ChargebeeContracts6.ItemPrices.Request.Create.ProrationType? = nil,
            externalName: String? = nil,
            currencyCode: String? = nil,
            priceVariantId: String? = nil,
            isTaxable: Bool? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            metadata: Chargebee.Encoded<JSON>? = nil,
            showDescriptionInInvoices: Bool? = nil,
            showDescriptionInQuotes: Bool? = nil,
            usageAccumulationResetFrequency: ChargebeeContracts6.ItemPrices.Request.Create.UsageAccumulationResetFrequency? = nil,
            businessEntityId: String? = nil,
            pricingModel: ChargebeeContracts6.ItemPrices.Request.Create.PricingModel? = nil,
            price: Int64? = nil,
            priceInDecimal: String? = nil,
            periodUnit: ChargebeeContracts6.ItemPrices.Request.Create.PeriodUnit? = nil,
            period: Int32? = nil,
            trialPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.TrialPeriodUnit? = nil,
            trialPeriod: Int32? = nil,
            shippingPeriod: Int32? = nil,
            shippingPeriodUnit: ChargebeeContracts6.ItemPrices.Request.Create.ShippingPeriodUnit? = nil,
            billingCycles: Int32? = nil,
            trialEndAction: ChargebeeContracts6.ItemPrices.Request.Create.TrialEndAction? = nil,
            taxDetail: ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail? = nil,
            accountingDetail: ChargebeeContracts6.ItemPrices.Request.Create.AccountingDetail? = nil,
            tiers: ChargebeeContracts6.ItemPrices.Request.Create.Tiers? = nil,
            taxProvidersFields: ChargebeeContracts6.ItemPrices.Request.Create.TaxProvidersFields? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.name = name
            self.itemId = itemId
            self.description = description
            self.invoiceNotes = invoiceNotes
            self.prorationType = prorationType
            self.externalName = externalName
            self.currencyCode = currencyCode
            self.priceVariantId = priceVariantId
            self.isTaxable = isTaxable
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.metadata = metadata
            self.showDescriptionInInvoices = showDescriptionInInvoices
            self.showDescriptionInQuotes = showDescriptionInQuotes
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
            self.businessEntityId = businessEntityId
            self.pricingModel = pricingModel
            self.price = price
            self.priceInDecimal = priceInDecimal
            self.periodUnit = periodUnit
            self.period = period
            self.trialPeriodUnit = trialPeriodUnit
            self.trialPeriod = trialPeriod
            self.shippingPeriod = shippingPeriod
            self.shippingPeriodUnit = shippingPeriodUnit
            self.billingCycles = billingCycles
            self.trialEndAction = trialEndAction
            self.taxDetail = taxDetail
            self.accountingDetail = accountingDetail
            self.tiers = tiers
            self.taxProvidersFields = taxProvidersFields
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request {
    public struct DifferentialPricesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts6.ItemPrices.Request {
    @Form(keys: .snake)
    public struct DifferentialPrices: Hashable, Sendable, Form.Coded {
        public var parentItemId: String
        public var price: Int64?
        public var priceInDecimal: String?
        public var businessEntityId: String?
        public var parentPeriods: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods?
        public var tiers: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers?

        public init(
            parentItemId: String,
            price: Int64? = nil,
            priceInDecimal: String? = nil,
            businessEntityId: String? = nil,
            parentPeriods: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods? = nil,
            tiers: ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers? = nil
        ) {
            self.parentItemId = parentItemId
            self.price = price
            self.priceInDecimal = priceInDecimal
            self.businessEntityId = businessEntityId
            self.parentPeriods = parentPeriods
            self.tiers = tiers
        }
    }
}

extension ChargebeeContracts6.ItemPrices {
    public enum Reply {}
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.ItemPrices.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.ItemPrices.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPrices: Hashable, Sendable, JSON.Coded {
        public var differentialPrice: Chargebee.DifferentialPrice

        public init(differentialPrice: Chargebee.DifferentialPrice) {
            self.differentialPrice = differentialPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.GetHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.GetHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.UpdateHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.UpdateHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.Update.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.UsageAccumulationResetFrequency {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.PricingModel {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.TrialPeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.ShippingPeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.Tiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Update.Tiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case partialTerm = "partial_term"
        case fullTerm = "full_term"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum UsageAccumulationResetFrequency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency = "subscription_billing_frequency"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum PricingModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum TrialPeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum ShippingPeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    @Form(keys: .snake)
    public struct TaxDetail: Hashable, Sendable, Form.Coded {
        public var taxProfileId: String?
        public var avalaraTaxCode: String?
        public var hsnCode: String?
        public var avalaraSaleType: ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?
        public var taxjarProductCode: String?

        public init(
            taxProfileId: String? = nil,
            avalaraTaxCode: String? = nil,
            hsnCode: String? = nil,
            avalaraSaleType: ChargebeeContracts6.ItemPrices.Request.Update.TaxDetail.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil,
            taxjarProductCode: String? = nil
        ) {
            self.taxProfileId = taxProfileId
            self.avalaraTaxCode = avalaraTaxCode
            self.hsnCode = hsnCode
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.taxjarProductCode = taxjarProductCode
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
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

extension ChargebeeContracts6.ItemPrices.Request.Update {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts6.ItemPrices.Request.Update.Tiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts6.ItemPrices.Request.Update.Tiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Update {
    @Form(keys: .snake)
    public struct TaxProvidersFields: Hashable, Sendable, Form.Coded {
        public var providerName: [String]
        public var fieldId: [String]
        public var fieldValue: [String]

        public init(providerName: [String], fieldId: [String], fieldValue: [String]) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.DeleteHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.DeleteHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PricingModel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.PricingModel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemFamilyId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.ItemType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PriceVariantId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct TrialPeriod: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct TrialPeriodUnit: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.TrialPeriodUnit.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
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

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts6.ItemPrices.Request.ListQuery.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts6.ItemPrices.Request.ListQuery.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PeriodUnit: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.PeriodUnit.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Period: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts6.ItemPrices.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts6.ItemPrices.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts6.ItemPrices.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.CreateHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.CreateHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.Create.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.UsageAccumulationResetFrequency {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.PricingModel {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.TrialPeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.ShippingPeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.Tiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.Create.Tiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case partialTerm = "partial_term"
        case fullTerm = "full_term"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum UsageAccumulationResetFrequency: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency = "subscription_billing_frequency"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum PricingModel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flatFee = "flat_fee"
        case perUnit = "per_unit"
        case tiered
        case volume
        case stairstep
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum TrialPeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case month
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum ShippingPeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct TaxDetail: Hashable, Sendable, Form.Coded {
        public var taxProfileId: String?
        public var avalaraTaxCode: String?
        public var hsnCode: String?
        public var avalaraSaleType: ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?
        public var taxjarProductCode: String?

        public init(
            taxProfileId: String? = nil,
            avalaraTaxCode: String? = nil,
            hsnCode: String? = nil,
            avalaraSaleType: ChargebeeContracts6.ItemPrices.Request.Create.TaxDetail.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil,
            taxjarProductCode: String? = nil
        ) {
            self.taxProfileId = taxProfileId
            self.avalaraTaxCode = avalaraTaxCode
            self.hsnCode = hsnCode
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.taxjarProductCode = taxjarProductCode
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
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

extension ChargebeeContracts6.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts6.ItemPrices.Request.Create.Tiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts6.ItemPrices.Request.Create.Tiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.Create {
    @Form(keys: .snake)
    public struct TaxProvidersFields: Hashable, Sendable, Form.Coded {
        public var providerName: [String]
        public var fieldId: [String]
        public var fieldValue: [String]

        public init(providerName: [String], fieldId: [String], fieldValue: [String]) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPricesHeaders {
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

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices {
    @Form(keys: .snake)
    public struct ParentPeriods: Hashable, Sendable, Form.Coded {
        public var periodUnit: [ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods.PeriodUnit]
        public var period: [String]?

        public init(periodUnit: [ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.ParentPeriods.PeriodUnit], period: [String]? = nil) {
            self.periodUnit = periodUnit
            self.period = period
        }
    }
}

extension ChargebeeContracts6.ItemPrices.Request.DifferentialPrices {
    @Form(keys: .snake)
    public struct Tiers: Hashable, Sendable, Form.Coded {
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts6.ItemPrices.Request.DifferentialPrices.Tiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}
