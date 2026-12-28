public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionScheduledCancellationRemovedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.Indirect<Chargebee.SubscriptionScheduledCancellationRemovedEvent.Content>

        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.Indirect<Chargebee.SubscriptionScheduledCancellationRemovedEvent.Content>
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

extension Chargebee.SubscriptionScheduledCancellationRemovedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var subscription: Chargebee.Subscription
        public var customer: Chargebee.Customer
        public var card: Chargebee.Card
        public var advanceInvoiceSchedule: Chargebee.AdvanceInvoiceSchedule

        @inline(never)
        public init(subscription: Chargebee.Subscription, customer: Chargebee.Customer, card: Chargebee.Card, advanceInvoiceSchedule: Chargebee.AdvanceInvoiceSchedule) {
            self.subscription = subscription
            self.customer = customer
            self.card = card
            self.advanceInvoiceSchedule = advanceInvoiceSchedule
        }
    }
}
