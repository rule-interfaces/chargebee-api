public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelSubscriptionItemResubscribedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.OmnichannelSubscriptionItemResubscribedEvent.Content

        @inline(never)
        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.OmnichannelSubscriptionItemResubscribedEvent.Content
        ) {
            self.id = id
            self.occurredAt = occurredAt
            self.source = source
            self.object = object
            self.apiVersion = apiVersion
            self.eventType = eventType
            self.webhookStatus = webhookStatus
            self.content = content
        }
    }
}

extension Chargebee.OmnichannelSubscriptionItemResubscribedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscriptionItem: Chargebee.OmnichannelSubscriptionItem
        public var omnichannelSubscription: Chargebee.OmnichannelSubscription
        public var omnichannelTransaction: Chargebee.OmnichannelTransaction
        public var omnichannelSubscriptionItemScheduledChange: Chargebee.OmnichannelSubscriptionItemScheduledChange
        public var customer: Chargebee.Customer

        @inline(never)
        public init(
            omnichannelSubscriptionItem: Chargebee.OmnichannelSubscriptionItem,
            omnichannelSubscription: Chargebee.OmnichannelSubscription,
            omnichannelTransaction: Chargebee.OmnichannelTransaction,
            omnichannelSubscriptionItemScheduledChange: Chargebee.OmnichannelSubscriptionItemScheduledChange,
            customer: Chargebee.Customer
        ) {
            self.omnichannelSubscriptionItem = omnichannelSubscriptionItem
            self.omnichannelSubscription = omnichannelSubscription
            self.omnichannelTransaction = omnichannelTransaction
            self.omnichannelSubscriptionItemScheduledChange = omnichannelSubscriptionItemScheduledChange
            self.customer = customer
        }
    }
}
