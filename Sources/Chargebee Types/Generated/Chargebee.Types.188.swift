public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSucceededEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.Indirect<Chargebee.PaymentSucceededEvent.Content>

        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.Indirect<Chargebee.PaymentSucceededEvent.Content>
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

extension Chargebee.PaymentSucceededEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction
        public var invoice: Chargebee.Invoice
        public var customer: Chargebee.Customer
        public var subscription: Chargebee.Subscription
        public var card: Chargebee.Card
        public var paymentIntent: Chargebee.PaymentIntent

        @inline(never)
        public init(
            transaction: Chargebee.Transaction,
            invoice: Chargebee.Invoice,
            customer: Chargebee.Customer,
            subscription: Chargebee.Subscription,
            card: Chargebee.Card,
            paymentIntent: Chargebee.PaymentIntent
        ) {
            self.transaction = transaction
            self.invoice = invoice
            self.customer = customer
            self.subscription = subscription
            self.card = card
            self.paymentIntent = paymentIntent
        }
    }
}
