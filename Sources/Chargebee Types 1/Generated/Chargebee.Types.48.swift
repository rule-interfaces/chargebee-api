public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessRule: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var active: Bool
        public var updatedAt: Int64
        public var createdBy: String
        public var createdAt: Int64
        public var description: String?
        public var latestVersion: Int32?
        public var releasedAt: Int64?
        public var releasedBy: String?
        public var updatedBy: String?
        public var tags: [JSON]?
        public var structuredExpression: JSON?
        public var actionsOnSuccess: [JSON]?
        public var resourceVersion: Int64?

        public init(
            id: String,
            name: String,
            active: Bool,
            updatedAt: Int64,
            createdBy: String,
            createdAt: Int64,
            description: String? = nil,
            latestVersion: Int32? = nil,
            releasedAt: Int64? = nil,
            releasedBy: String? = nil,
            updatedBy: String? = nil,
            tags: [JSON]? = nil,
            structuredExpression: JSON? = nil,
            actionsOnSuccess: [JSON]? = nil,
            resourceVersion: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.active = active
            self.updatedAt = updatedAt
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.description = description
            self.latestVersion = latestVersion
            self.releasedAt = releasedAt
            self.releasedBy = releasedBy
            self.updatedBy = updatedBy
            self.tags = tags
            self.structuredExpression = structuredExpression
            self.actionsOnSuccess = actionsOnSuccess
            self.resourceVersion = resourceVersion
        }
    }
}
