public import Chargebee_Types
public import Chargebee_Types_2
public import Coder
import Coder_Macros
public import Decimal
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            var attachedItems: ChargebeeContracts6.Items.AttachedItems { get }
            var itemEntitlements: ChargebeeContracts6.Items.ItemEntitlements { get }
            func list(
                _ query: ChargebeeContracts6.Items.Request.ListQuery,
                _ headers: ChargebeeContracts6.Items.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.List
            func create(
                _ headers: ChargebeeContracts6.Items.Request.CreateHeaders,
                _ request: ChargebeeContracts6.Items.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Create
            func delete(itemId: String, _ headers: ChargebeeContracts6.Items.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Delete
            func get(itemId: String, _ headers: ChargebeeContracts6.Items.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Get
            func update(
                itemId: String,
                _ headers: ChargebeeContracts6.Items.Request.UpdateHeaders,
                _ request: ChargebeeContracts6.Items.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Update
        }
    }
}

extension ChargebeeContracts6.Items: HTTP.Interface {}

extension ChargebeeContracts6.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/items"
        HTTP.Query.form(ChargebeeContracts6.Items.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.Items.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/items"
        HTTP.Header.record(ChargebeeContracts6.Items.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.Items.Request.Create.self)
    }
}

extension ChargebeeContracts6.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/items"
        \.itemId
        "delete"
        HTTP.Header.record(ChargebeeContracts6.Items.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts6.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/items"
        \.itemId
        HTTP.Header.record(ChargebeeContracts6.Items.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts6.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/items"
        \.itemId
        HTTP.Header.record(ChargebeeContracts6.Items.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.Items.Request.Update.self)
    }
}

extension ChargebeeContracts6.Items {
    public enum Request {}
}

extension ChargebeeContracts6.Items.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts6.Items.Request.ListQuery.Id?
        public var itemFamilyId: ChargebeeContracts6.Items.Request.ListQuery.ItemFamilyId?
        public var type: ChargebeeContracts6.Items.Request.ListQuery.TypeValue?
        public var name: ChargebeeContracts6.Items.Request.ListQuery.Name?
        public var itemApplicability: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability?
        public var status: ChargebeeContracts6.Items.Request.ListQuery.Status?
        public var isGiftable: ChargebeeContracts6.Items.Request.ListQuery.IsGiftable?
        public var updatedAt: ChargebeeContracts6.Items.Request.ListQuery.UpdatedAt?
        public var enabledForCheckout: ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout?
        public var enabledInPortal: ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal?
        public var metered: ChargebeeContracts6.Items.Request.ListQuery.Metered?
        public var usageCalculation: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation?
        public var channel: ChargebeeContracts6.Items.Request.ListQuery.Channel?
        public var businessEntityId: ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources?
        public var sortBy: ChargebeeContracts6.Items.Request.ListQuery.SortBy?
        public var bundleConfiguration: ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts6.Items.Request.ListQuery.Id? = nil,
            itemFamilyId: ChargebeeContracts6.Items.Request.ListQuery.ItemFamilyId? = nil,
            type: ChargebeeContracts6.Items.Request.ListQuery.TypeValue? = nil,
            name: ChargebeeContracts6.Items.Request.ListQuery.Name? = nil,
            itemApplicability: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability? = nil,
            status: ChargebeeContracts6.Items.Request.ListQuery.Status? = nil,
            isGiftable: ChargebeeContracts6.Items.Request.ListQuery.IsGiftable? = nil,
            updatedAt: ChargebeeContracts6.Items.Request.ListQuery.UpdatedAt? = nil,
            enabledForCheckout: ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout? = nil,
            enabledInPortal: ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal? = nil,
            metered: ChargebeeContracts6.Items.Request.ListQuery.Metered? = nil,
            usageCalculation: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation? = nil,
            channel: ChargebeeContracts6.Items.Request.ListQuery.Channel? = nil,
            businessEntityId: ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources? = nil,
            sortBy: ChargebeeContracts6.Items.Request.ListQuery.SortBy? = nil,
            bundleConfiguration: ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.itemFamilyId = itemFamilyId
            self.type = type
            self.name = name
            self.itemApplicability = itemApplicability
            self.status = status
            self.isGiftable = isGiftable
            self.updatedAt = updatedAt
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.metered = metered
            self.usageCalculation = usageCalculation
            self.channel = channel
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.sortBy = sortBy
            self.bundleConfiguration = bundleConfiguration
        }
    }
}

extension ChargebeeContracts6.Items.Request {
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

extension ChargebeeContracts6.Items.Request {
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

extension ChargebeeContracts6.Items.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var name: String
        public var type: ChargebeeContracts6.Items.Request.Create.TypeValue
        public var itemFamilyId: String
        public var description: String?
        public var isGiftable: Bool?
        public var isShippable: Bool?
        public var externalName: String?
        public var enabledInPortal: Bool?
        public var redirectUrl: String?
        public var enabledForCheckout: Bool?
        public var itemApplicability: ChargebeeContracts6.Items.Request.Create.ItemApplicability?
        public var applicableItems: [String]?
        public var unit: String?
        public var giftClaimRedirectUrl: String?
        public var includedInMrr: Bool?
        public var metered: Bool?
        public var usageCalculation: ChargebeeContracts6.Items.Request.Create.UsageCalculation?
        public var isPercentagePricing: Bool?
        public var metadata: Chargebee.Encoded<JSON>?
        public var businessEntityId: String?
        public var bundleConfiguration: ChargebeeContracts6.Items.Request.Create.BundleConfiguration?
        public var bundleItemsToAdd: ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd?
        @Remaining
        public var additional: [String: String]

        public init(
            id: String,
            name: String,
            type: ChargebeeContracts6.Items.Request.Create.TypeValue,
            itemFamilyId: String,
            description: String? = nil,
            isGiftable: Bool? = nil,
            isShippable: Bool? = nil,
            externalName: String? = nil,
            enabledInPortal: Bool? = nil,
            redirectUrl: String? = nil,
            enabledForCheckout: Bool? = nil,
            itemApplicability: ChargebeeContracts6.Items.Request.Create.ItemApplicability? = nil,
            applicableItems: [String]? = nil,
            unit: String? = nil,
            giftClaimRedirectUrl: String? = nil,
            includedInMrr: Bool? = nil,
            metered: Bool? = nil,
            usageCalculation: ChargebeeContracts6.Items.Request.Create.UsageCalculation? = nil,
            isPercentagePricing: Bool? = nil,
            metadata: Chargebee.Encoded<JSON>? = nil,
            businessEntityId: String? = nil,
            bundleConfiguration: ChargebeeContracts6.Items.Request.Create.BundleConfiguration? = nil,
            bundleItemsToAdd: ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.itemFamilyId = itemFamilyId
            self.description = description
            self.isGiftable = isGiftable
            self.isShippable = isShippable
            self.externalName = externalName
            self.enabledInPortal = enabledInPortal
            self.redirectUrl = redirectUrl
            self.enabledForCheckout = enabledForCheckout
            self.itemApplicability = itemApplicability
            self.applicableItems = applicableItems
            self.unit = unit
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.includedInMrr = includedInMrr
            self.metered = metered
            self.usageCalculation = usageCalculation
            self.isPercentagePricing = isPercentagePricing
            self.metadata = metadata
            self.businessEntityId = businessEntityId
            self.bundleConfiguration = bundleConfiguration
            self.bundleItemsToAdd = bundleItemsToAdd
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.Items.Request {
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

extension ChargebeeContracts6.Items.Request {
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

extension ChargebeeContracts6.Items.Request {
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

extension ChargebeeContracts6.Items.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var description: String?
        public var isShippable: Bool?
        public var externalName: String?
        public var itemFamilyId: String?
        public var enabledInPortal: Bool?
        public var redirectUrl: String?
        public var enabledForCheckout: Bool?
        public var itemApplicability: ChargebeeContracts6.Items.Request.Update.ItemApplicability?
        public var applicableItems: [String]?
        public var unit: String?
        public var giftClaimRedirectUrl: String?
        public var metadata: Chargebee.Encoded<JSON>?
        public var includedInMrr: Bool?
        public var status: ChargebeeContracts6.Items.Request.Update.Status?
        public var isPercentagePricing: Bool?
        public var bundleConfiguration: ChargebeeContracts6.Items.Request.Update.BundleConfiguration?
        public var bundleItemsToAdd: ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd?
        public var bundleItemsToUpdate: ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate?
        public var bundleItemsToRemove: ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove?
        @Remaining
        public var additional: [String: String]

        public init(
            name: String? = nil,
            description: String? = nil,
            isShippable: Bool? = nil,
            externalName: String? = nil,
            itemFamilyId: String? = nil,
            enabledInPortal: Bool? = nil,
            redirectUrl: String? = nil,
            enabledForCheckout: Bool? = nil,
            itemApplicability: ChargebeeContracts6.Items.Request.Update.ItemApplicability? = nil,
            applicableItems: [String]? = nil,
            unit: String? = nil,
            giftClaimRedirectUrl: String? = nil,
            metadata: Chargebee.Encoded<JSON>? = nil,
            includedInMrr: Bool? = nil,
            status: ChargebeeContracts6.Items.Request.Update.Status? = nil,
            isPercentagePricing: Bool? = nil,
            bundleConfiguration: ChargebeeContracts6.Items.Request.Update.BundleConfiguration? = nil,
            bundleItemsToAdd: ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd? = nil,
            bundleItemsToUpdate: ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate? = nil,
            bundleItemsToRemove: ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove? = nil,
            additional: [String: String] = [:]
        ) {
            self.name = name
            self.description = description
            self.isShippable = isShippable
            self.externalName = externalName
            self.itemFamilyId = itemFamilyId
            self.enabledInPortal = enabledInPortal
            self.redirectUrl = redirectUrl
            self.enabledForCheckout = enabledForCheckout
            self.itemApplicability = itemApplicability
            self.applicableItems = applicableItems
            self.unit = unit
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.metadata = metadata
            self.includedInMrr = includedInMrr
            self.status = status
            self.isPercentagePricing = isPercentagePricing
            self.bundleConfiguration = bundleConfiguration
            self.bundleItemsToAdd = bundleItemsToAdd
            self.bundleItemsToUpdate = bundleItemsToUpdate
            self.bundleItemsToRemove = bundleItemsToRemove
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.Items {
    public enum Reply {}
}

extension ChargebeeContracts6.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.Items.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.Items.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var item: Chargebee.Item

        public init(item: Chargebee.Item) {
            self.item = item
        }
    }
}

extension ChargebeeContracts6.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var item: Chargebee.Item

        public init(item: Chargebee.Item) {
            self.item = item
        }
    }
}

extension ChargebeeContracts6.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var item: Chargebee.Item

        public init(item: Chargebee.Item) {
            self.item = item
        }
    }
}

extension ChargebeeContracts6.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var item: Chargebee.Item

        public init(item: Chargebee.Item) {
            self.item = item
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.IsGiftable.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.IsGiftable {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Metered.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Metered {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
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

extension ChargebeeContracts6.Items.Request.ListQuery {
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

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts6.Items.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemApplicability: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.Is?
        public var isNot: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.IsNot?
        public var `in`: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.In?
        public var notIn: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.NotIn?

        public init(
            is: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.Is? = nil,
            isNot: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.IsNot? = nil,
            in: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.In? = nil,
            notIn: ChargebeeContracts6.Items.Request.ListQuery.ItemApplicability.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts6.Items.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts6.Items.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts6.Items.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts6.Items.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts6.Items.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts6.Items.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts6.Items.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsGiftable: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.IsGiftable.Is?

        public init(is: ChargebeeContracts6.Items.Request.ListQuery.IsGiftable.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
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

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct EnabledForCheckout: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout.Is?

        public init(is: ChargebeeContracts6.Items.Request.ListQuery.EnabledForCheckout.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct EnabledInPortal: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal.Is?

        public init(is: ChargebeeContracts6.Items.Request.ListQuery.EnabledInPortal.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct Metered: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.Metered.Is?

        public init(is: ChargebeeContracts6.Items.Request.ListQuery.Metered.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct UsageCalculation: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.Is?
        public var isNot: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.IsNot?
        public var `in`: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.In?
        public var notIn: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.NotIn?

        public init(
            is: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.Is? = nil,
            isNot: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.IsNot? = nil,
            in: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.In? = nil,
            notIn: ChargebeeContracts6.Items.Request.ListQuery.UsageCalculation.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts6.Items.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts6.Items.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts6.Items.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts6.Items.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts6.Items.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts6.Items.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts6.Items.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts6.Items.Request.ListQuery.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts6.Items.Request.ListQuery.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts6.Items.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts6.Items.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(asc: ChargebeeContracts6.Items.Request.ListQuery.SortBy.Asc? = nil, desc: ChargebeeContracts6.Items.Request.ListQuery.SortBy.Desc? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListQuery {
    @Form(keys: .snake)
    public struct BundleConfiguration: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration.TypeValue?

        public init(type: ChargebeeContracts6.Items.Request.ListQuery.BundleConfiguration.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension ChargebeeContracts6.Items.Request.ListHeaders {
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

extension ChargebeeContracts6.Items.Request.ListHeaders {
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

extension ChargebeeContracts6.Items.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var item: Chargebee.Item

        public init(item: Chargebee.Item) {
            self.item = item
        }
    }
}

extension ChargebeeContracts6.Items.Request.CreateHeaders {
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

extension ChargebeeContracts6.Items.Request.CreateHeaders {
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

extension ChargebeeContracts6.Items.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Create.ItemApplicability {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Create.UsageCalculation {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.Create {
    public enum ItemApplicability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.Create {
    public enum UsageCalculation: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts6.Items.Request.Create {
    @Form(keys: .snake)
    public struct BundleConfiguration: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension ChargebeeContracts6.Items.Request.Create {
    @Form(keys: .snake)
    public struct BundleItemsToAdd: Hashable, Sendable, Form.Coded {
        public var itemId: [String]?
        public var itemType: [ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd.ItemType]?
        public var quantity: [Int32]?
        public var priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]?

        public init(
            itemId: [String]? = nil,
            itemType: [ChargebeeContracts6.Items.Request.Create.BundleItemsToAdd.ItemType]? = nil,
            quantity: [Int32]? = nil,
            priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]? = nil
        ) {
            self.itemId = itemId
            self.itemType = itemType
            self.quantity = quantity
            self.priceAllocation = priceAllocation
        }
    }
}

extension ChargebeeContracts6.Items.Request.DeleteHeaders {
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

extension ChargebeeContracts6.Items.Request.DeleteHeaders {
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

extension ChargebeeContracts6.Items.Request.GetHeaders {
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

extension ChargebeeContracts6.Items.Request.GetHeaders {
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

extension ChargebeeContracts6.Items.Request.UpdateHeaders {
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

extension ChargebeeContracts6.Items.Request.UpdateHeaders {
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

extension ChargebeeContracts6.Items.Request.Update.ItemApplicability {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Update.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove.ItemType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove {
    public enum ItemType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    public enum ItemApplicability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    @Form(keys: .snake)
    public struct BundleConfiguration: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    @Form(keys: .snake)
    public struct BundleItemsToAdd: Hashable, Sendable, Form.Coded {
        public var itemId: [String]?
        public var itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd.ItemType]?
        public var quantity: [Int32]?
        public var priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]?

        public init(
            itemId: [String]? = nil,
            itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToAdd.ItemType]? = nil,
            quantity: [Int32]? = nil,
            priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]? = nil
        ) {
            self.itemId = itemId
            self.itemType = itemType
            self.quantity = quantity
            self.priceAllocation = priceAllocation
        }
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    @Form(keys: .snake)
    public struct BundleItemsToUpdate: Hashable, Sendable, Form.Coded {
        public var itemId: [String]?
        public var itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate.ItemType]?
        public var quantity: [Int32]?
        public var priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]?

        public init(
            itemId: [String]? = nil,
            itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToUpdate.ItemType]? = nil,
            quantity: [Int32]? = nil,
            priceAllocation: [Coder::Coder.Text<Decimal::Decimal.Format128>]? = nil
        ) {
            self.itemId = itemId
            self.itemType = itemType
            self.quantity = quantity
            self.priceAllocation = priceAllocation
        }
    }
}

extension ChargebeeContracts6.Items.Request.Update {
    @Form(keys: .snake)
    public struct BundleItemsToRemove: Hashable, Sendable, Form.Coded {
        public var itemId: [String]?
        public var itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove.ItemType]?

        public init(itemId: [String]? = nil, itemType: [ChargebeeContracts6.Items.Request.Update.BundleItemsToRemove.ItemType]? = nil) {
            self.itemId = itemId
            self.itemType = itemType
        }
    }
}
