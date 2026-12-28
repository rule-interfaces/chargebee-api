public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageReminderInfo: Hashable, Sendable, JSON.Coded {
        public var usageDateStart: Int64?
        public var usageDateEnd: Int64?

        public init(usageDateStart: Int64? = nil, usageDateEnd: Int64? = nil) {
            self.usageDateStart = usageDateStart
            self.usageDateEnd = usageDateEnd
        }
    }
}
