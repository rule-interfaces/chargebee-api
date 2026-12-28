public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var changeType: String?

        public init(changeType: String? = nil) {
            self.changeType = changeType
        }
    }
}
