public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundInitiatedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.Indirect<Chargebee.RefundInitiatedEvent.Content>

        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.Indirect<Chargebee.RefundInitiatedEvent.Content>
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

extension Chargebee.RefundInitiatedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote
        public var customer: Chargebee.Customer
        public var subscription: Chargebee.Subscription
        public var card: Chargebee.Card

        @inline(never)
        public init(
            transaction: Chargebee.Transaction,
            invoice: Chargebee.Invoice,
            creditNote: Chargebee.CreditNote,
            customer: Chargebee.Customer,
            subscription: Chargebee.Subscription,
            card: Chargebee.Card
        ) {
            self.transaction = transaction
            self.invoice = invoice
            self.creditNote = creditNote
            self.customer = customer
            self.subscription = subscription
            self.card = card
        }
    }
}
