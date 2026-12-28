public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingPageSession: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        public var createdAt: Int64?
        public var expiresAt: Int64?

        public init(id: String? = nil, url: String? = nil, createdAt: Int64? = nil, expiresAt: Int64? = nil) {
            self.id = id
            self.url = url
            self.createdAt = createdAt
            self.expiresAt = expiresAt
        }
    }
}
