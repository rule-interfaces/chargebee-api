public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessRulesetRule: Hashable, Sendable, JSON.Coded {
        public var ruleId: String
        public var priority: Int32

        public init(ruleId: String, priority: Int32) {
            self.ruleId = ruleId
            self.priority = priority
        }
    }
}
