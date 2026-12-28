public import Chargebee_Types_1
public import Chargebee_Types_2
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPriceEntitlementsRemovedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.ItemPriceEntitlementsRemovedEvent.Content

        public init(
            id: String,
            occurredAt: Int64,
            source: String,
            object: String,
            apiVersion: String,
            eventType: String,
            webhookStatus: String,
            content: Chargebee.ItemPriceEntitlementsRemovedEvent.Content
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

extension Chargebee.ItemPriceEntitlementsRemovedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var feature: Chargebee.Feature
        public var metadata: Chargebee.Metadata
        public var impactedItemPrice: Chargebee.ImpactedItemPrice
        public var impactedSubscription: Chargebee.ImpactedSubscription

        public init(feature: Chargebee.Feature, metadata: Chargebee.Metadata, impactedItemPrice: Chargebee.ImpactedItemPrice, impactedSubscription: Chargebee.ImpactedSubscription) {
            self.feature = feature
            self.metadata = metadata
            self.impactedItemPrice = impactedItemPrice
            self.impactedSubscription = impactedSubscription
        }
    }
}
