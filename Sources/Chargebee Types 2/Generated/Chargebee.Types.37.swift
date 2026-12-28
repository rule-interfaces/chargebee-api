public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pc2MigrationApplicableItem: Hashable, Sendable, JSON.Coded {
        public var pc1PlanCode: String?
        public var pc1PlanName: String?
        public var pc1AddonCode: String?
        public var pc2AddonName: String?
        public var pc2PlanName: String?
        public var pc2PlanCode: String?
        public var eventType: String?

        public init(
            pc1PlanCode: String? = nil,
            pc1PlanName: String? = nil,
            pc1AddonCode: String? = nil,
            pc2AddonName: String? = nil,
            pc2PlanName: String? = nil,
            pc2PlanCode: String? = nil,
            eventType: String? = nil
        ) {
            self.pc1PlanCode = pc1PlanCode
            self.pc1PlanName = pc1PlanName
            self.pc1AddonCode = pc1AddonCode
            self.pc2AddonName = pc2AddonName
            self.pc2PlanName = pc2PlanName
            self.pc2PlanCode = pc2PlanCode
            self.eventType = eventType
        }
    }
}
