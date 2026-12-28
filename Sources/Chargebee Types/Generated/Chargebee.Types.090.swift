public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverridesRemovedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.EntitlementOverridesRemovedEvent.Content

        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.EntitlementOverridesRemovedEvent.Content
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

extension Chargebee.EntitlementOverridesRemovedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var impactedSubscription: Chargebee.ImpactedSubscription
        public var metadata: Chargebee.Metadata

        public init(impactedSubscription: Chargebee.ImpactedSubscription, metadata: Chargebee.Metadata) {
            self.impactedSubscription = impactedSubscription
            self.metadata = metadata
        }
    }
}
