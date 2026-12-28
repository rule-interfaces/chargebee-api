public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnbilledChargesInvoicedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.UnbilledChargesInvoicedEvent.Content

        @inline(never)
        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.UnbilledChargesInvoicedEvent.Content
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

extension Chargebee.UnbilledChargesInvoicedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var unbilledCharges: [Chargebee.UnbilledCharge]
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(unbilledCharges: [Chargebee.UnbilledCharge], invoice: Chargebee.Invoice) {
            self.unbilledCharges = unbilledCharges
            self.invoice = invoice
        }
    }
}
