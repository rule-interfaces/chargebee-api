public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyRule: Hashable, Sendable, JSON.Coded {
        public var evaluate: Bool?
        public var ruleId: String?
        public var rulesetId: String?
        public var skipFailedRules: Bool?
        public var structuredExpression: JSON?
        public var context: JSON?
        public var rules: [Chargebee.ApplyRule.Rules]?

        public init(
            evaluate: Bool? = nil,
            ruleId: String? = nil,
            rulesetId: String? = nil,
            skipFailedRules: Bool? = nil,
            structuredExpression: JSON? = nil,
            context: JSON? = nil,
            rules: [Chargebee.ApplyRule.Rules]? = nil
        ) {
            self.evaluate = evaluate
            self.ruleId = ruleId
            self.rulesetId = rulesetId
            self.skipFailedRules = skipFailedRules
            self.structuredExpression = structuredExpression
            self.context = context
            self.rules = rules
        }
    }
}

extension Chargebee.ApplyRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int32?
        public var name: String?
        public var description: String?
        public var evaluationResult: Bool?
        public var errorMessage: String?
        public var actions: [JSON]?

        public init(id: String, version: Int32? = nil, name: String? = nil, description: String? = nil, evaluationResult: Bool? = nil, errorMessage: String? = nil, actions: [JSON]? = nil) {
            self.id = id
            self.version = version
            self.name = name
            self.description = description
            self.evaluationResult = evaluationResult
            self.errorMessage = errorMessage
            self.actions = actions
        }
    }
}
