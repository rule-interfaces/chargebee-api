public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualBankAccountDeletedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.VirtualBankAccountDeletedEvent.Content

        @inline(never)
        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.VirtualBankAccountDeletedEvent.Content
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

extension Chargebee.VirtualBankAccountDeletedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var virtualBankAccount: Chargebee.VirtualBankAccount

        @inline(never)
        public init(customer: Chargebee.Customer, virtualBankAccount: Chargebee.VirtualBankAccount) {
            self.customer = customer
            self.virtualBankAccount = virtualBankAccount
        }
    }
}
