public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MeterConfiguration: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var value: JSON?

        public init(name: String? = nil, createdAt: Int64? = nil, updatedAt: Int64? = nil, value: JSON? = nil) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.value = value
        }
    }
}
