public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmnichannelOneTimeOrderItemCancelledEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.OmnichannelOneTimeOrderItemCancelledEvent.Content

        @inline(never)
        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.OmnichannelOneTimeOrderItemCancelledEvent.Content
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

extension Chargebee.OmnichannelOneTimeOrderItemCancelledEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder
        public var omnichannelOneTimeOrderItem: Chargebee.OmnichannelOneTimeOrderItem
        public var omnichannelTransaction: Chargebee.OmnichannelTransaction
        public var customer: Chargebee.Customer

        @inline(never)
        public init(
            omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder,
            omnichannelOneTimeOrderItem: Chargebee.OmnichannelOneTimeOrderItem,
            omnichannelTransaction: Chargebee.OmnichannelTransaction,
            customer: Chargebee.Customer
        ) {
            self.omnichannelOneTimeOrder = omnichannelOneTimeOrder
            self.omnichannelOneTimeOrderItem = omnichannelOneTimeOrderItem
            self.omnichannelTransaction = omnichannelTransaction
            self.customer = customer
        }
    }
}
