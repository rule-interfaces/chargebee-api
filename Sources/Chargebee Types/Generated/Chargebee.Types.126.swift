public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LedgerUpdatedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.LedgerUpdatedEvent.Content

        public init(id: String, occurredAt: Int64, source: String, object: String, apiVersion: String, eventType: String, webhookStatus: String, content: Chargebee.LedgerUpdatedEvent.Content) {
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

extension Chargebee.LedgerUpdatedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var ledgerOperations: [Chargebee.LedgerOperation]
        public var ledgerAccountBalance: Chargebee.LedgerAccountBalance
        public var grantBlocks: [Chargebee.GrantBlock]
        public var ledgerEntries: [Chargebee.LedgerEntry]

        public init(ledgerOperations: [Chargebee.LedgerOperation], ledgerAccountBalance: Chargebee.LedgerAccountBalance, grantBlocks: [Chargebee.GrantBlock], ledgerEntries: [Chargebee.LedgerEntry]) {
            self.ledgerOperations = ledgerOperations
            self.ledgerAccountBalance = ledgerAccountBalance
            self.grantBlocks = grantBlocks
            self.ledgerEntries = ledgerEntries
        }
    }
}
