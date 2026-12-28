public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldConfig: Hashable, Sendable, JSON.Coded {
        public var entityType: Chargebee.CustomFieldConfig.EntityType
        public var apiName: String
        public var displayName: String
        public var fieldDatatype: Chargebee.CustomFieldConfig.FieldDatatype
        public var required: Bool
        public var props: String
        public var status: Chargebee.CustomFieldConfig.Status
        public var publishedStatus: Chargebee.CustomFieldConfig.PublishedStatus
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var editUi: Chargebee.CustomFieldConfig.EditUi?
        public var description: String?
        public var fieldOrder: Int32?

        public init(
            entityType: Chargebee.CustomFieldConfig.EntityType,
            apiName: String,
            displayName: String,
            fieldDatatype: Chargebee.CustomFieldConfig.FieldDatatype,
            required: Bool,
            props: String,
            status: Chargebee.CustomFieldConfig.Status,
            publishedStatus: Chargebee.CustomFieldConfig.PublishedStatus,
            createdAt: Int64,
            modifiedAt: Int64,
            editUi: Chargebee.CustomFieldConfig.EditUi? = nil,
            description: String? = nil,
            fieldOrder: Int32? = nil
        ) {
            self.entityType = entityType
            self.apiName = apiName
            self.displayName = displayName
            self.fieldDatatype = fieldDatatype
            self.required = required
            self.props = props
            self.status = status
            self.publishedStatus = publishedStatus
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.editUi = editUi
            self.description = description
            self.fieldOrder = fieldOrder
        }
    }
}

extension Chargebee.CustomFieldConfig.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "subscription": .subscription
            case "invoice": .invoice
            case "quote": .quote
            case "credit_note": .creditNote
            case "transaction": .transaction
            case "plan": .plan
            case "addon": .addon
            case "coupon": .coupon
            case "order": .order
            case "item_family": .itemFamily
            case "item": .item
            case "item_price": .itemPrice
            case "plan_item": .planItem
            case "addon_item": .addonItem
            case "charge_item": .chargeItem
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge_price": .chargePrice
            case "differential_price": .differentialPrice
            case "attached_item": .attachedItem
            case "feature": .feature
            case "subscription_entitlement": .subscriptionEntitlement
            case "item_entitlement": .itemEntitlement
            case "business_entity": .businessEntity
            case "price_variant": .priceVariant
            case "omnichannel_subscription": .omnichannelSubscription
            case "omnichannel_subscription_item": .omnichannelSubscriptionItem
            case "omnichannel_transaction": .omnichannelTransaction
            case "recorded_purchase": .recordedPurchase
            case "omnichannel_subscription_item_scheduled_change": .omnichannelSubscriptionItemScheduledChange
            case "sales_order": .salesOrder
            case "omnichannel_one_time_order": .omnichannelOneTimeOrder
            case "omnichannel_one_time_order_item": .omnichannelOneTimeOrderItem
            case "usage_file": .usageFile
            case "business_rule": .businessRule
            case "business_ruleset": .businessRuleset
            case "alert_status": .alertStatus
            case "omnichannel_subscription_item_metric": .omnichannelSubscriptionItemMetric
            case "price_ramp": .priceRamp
            case "collections_reminder_sequence": .collectionsReminderSequence
            case "collections_payment_promise": .collectionsPaymentPromise
            case "collections_dispute": .collectionsDispute
            case "email_message": .emailMessage
            case "private_note": .privateNote
            case "task": .task
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .subscription: "subscription"
        case .invoice: "invoice"
        case .quote: "quote"
        case .creditNote: "credit_note"
        case .transaction: "transaction"
        case .plan: "plan"
        case .addon: "addon"
        case .coupon: "coupon"
        case .order: "order"
        case .itemFamily: "item_family"
        case .item: "item"
        case .itemPrice: "item_price"
        case .planItem: "plan_item"
        case .addonItem: "addon_item"
        case .chargeItem: "charge_item"
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .chargePrice: "charge_price"
        case .differentialPrice: "differential_price"
        case .attachedItem: "attached_item"
        case .feature: "feature"
        case .subscriptionEntitlement: "subscription_entitlement"
        case .itemEntitlement: "item_entitlement"
        case .businessEntity: "business_entity"
        case .priceVariant: "price_variant"
        case .omnichannelSubscription: "omnichannel_subscription"
        case .omnichannelSubscriptionItem: "omnichannel_subscription_item"
        case .omnichannelTransaction: "omnichannel_transaction"
        case .recordedPurchase: "recorded_purchase"
        case .omnichannelSubscriptionItemScheduledChange: "omnichannel_subscription_item_scheduled_change"
        case .salesOrder: "sales_order"
        case .omnichannelOneTimeOrder: "omnichannel_one_time_order"
        case .omnichannelOneTimeOrderItem: "omnichannel_one_time_order_item"
        case .usageFile: "usage_file"
        case .businessRule: "business_rule"
        case .businessRuleset: "business_ruleset"
        case .alertStatus: "alert_status"
        case .omnichannelSubscriptionItemMetric: "omnichannel_subscription_item_metric"
        case .priceRamp: "price_ramp"
        case .collectionsReminderSequence: "collections_reminder_sequence"
        case .collectionsPaymentPromise: "collections_payment_promise"
        case .collectionsDispute: "collections_dispute"
        case .emailMessage: "email_message"
        case .privateNote: "private_note"
        case .task: "task"
        case .other(let value): value
        }
    }
}

extension Chargebee.CustomFieldConfig.FieldDatatype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "long": .long
            case "double": .double
            case "timestamp": .timestamp
            case "email": .email
            case "url": .url
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .long: "long"
        case .double: "double"
        case .timestamp: "timestamp"
        case .email: "email"
        case .url: "url"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension Chargebee.CustomFieldConfig.EditUi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "text_area": .textArea
            case "date_time_field": .dateTimeField
            case "drop_down": .dropDown
            case "radio_button_horizontal": .radioButtonHorizontal
            case "radio_button_vertical": .radioButtonVertical
            case "date_field": .dateField
            case "check_box": .checkBox
            case "file": .file
            case "password": .password
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .textArea: "text_area"
        case .dateTimeField: "date_time_field"
        case .dropDown: "drop_down"
        case .radioButtonHorizontal: "radio_button_horizontal"
        case .radioButtonVertical: "radio_button_vertical"
        case .dateField: "date_field"
        case .checkBox: "check_box"
        case .file: "file"
        case .password: "password"
        case .other(let value): value
        }
    }
}

extension Chargebee.CustomFieldConfig.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Chargebee.CustomFieldConfig.PublishedStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "published": .published
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .published: "published"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Chargebee.CustomFieldConfig {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case quote
        case creditNote
        case transaction
        case plan
        case addon
        case coupon
        case order
        case itemFamily
        case item
        case itemPrice
        case planItem
        case addonItem
        case chargeItem
        case planPrice
        case addonPrice
        case chargePrice
        case differentialPrice
        case attachedItem
        case feature
        case subscriptionEntitlement
        case itemEntitlement
        case businessEntity
        case priceVariant
        case omnichannelSubscription
        case omnichannelSubscriptionItem
        case omnichannelTransaction
        case recordedPurchase
        case omnichannelSubscriptionItemScheduledChange
        case salesOrder
        case omnichannelOneTimeOrder
        case omnichannelOneTimeOrderItem
        case usageFile
        case businessRule
        case businessRuleset
        case alertStatus
        case omnichannelSubscriptionItemMetric
        case priceRamp
        case collectionsReminderSequence
        case collectionsPaymentPromise
        case collectionsDispute
        case emailMessage
        case privateNote
        case task
        case other(String)
    }
}

extension Chargebee.CustomFieldConfig {
    public enum FieldDatatype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case long
        case double
        case timestamp
        case email
        case url
        case date
        case other(String)
    }
}

extension Chargebee.CustomFieldConfig {
    public enum EditUi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case textArea
        case dateTimeField
        case dropDown
        case radioButtonHorizontal
        case radioButtonVertical
        case dateField
        case checkBox
        case file
        case password
        case other(String)
    }
}

extension Chargebee.CustomFieldConfig {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Chargebee.CustomFieldConfig {
    public enum PublishedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case published
        case draft
        case other(String)
    }
}
