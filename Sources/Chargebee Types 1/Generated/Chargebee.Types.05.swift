public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractTerm: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.ContractTerm.Status
        public var contractStart: Int64
        public var contractEnd: Int64
        public var billingCycle: Int32
        public var actionAtTermEnd: Chargebee.ContractTerm.ActionAtTermEnd
        public var totalContractValue: Int64
        public var totalContractValueBeforeTax: Int64
        public var createdAt: Int64
        public var subscriptionId: String
        public var cancellationCutoffPeriod: Int32?
        public var remainingBillingCycles: Int32?

        public init(
            id: String,
            status: Chargebee.ContractTerm.Status,
            contractStart: Int64,
            contractEnd: Int64,
            billingCycle: Int32,
            actionAtTermEnd: Chargebee.ContractTerm.ActionAtTermEnd,
            totalContractValue: Int64,
            totalContractValueBeforeTax: Int64,
            createdAt: Int64,
            subscriptionId: String,
            cancellationCutoffPeriod: Int32? = nil,
            remainingBillingCycles: Int32? = nil
        ) {
            self.id = id
            self.status = status
            self.contractStart = contractStart
            self.contractEnd = contractEnd
            self.billingCycle = billingCycle
            self.actionAtTermEnd = actionAtTermEnd
            self.totalContractValue = totalContractValue
            self.totalContractValueBeforeTax = totalContractValueBeforeTax
            self.createdAt = createdAt
            self.subscriptionId = subscriptionId
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.remainingBillingCycles = remainingBillingCycles
        }
    }
}

extension Chargebee.ContractTerm.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "completed": .completed
            case "cancelled": .cancelled
            case "terminated": .terminated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .terminated: "terminated"
        case .other(let value): value
        }
    }
}

extension Chargebee.ContractTerm.ActionAtTermEnd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "renew": .renew
            case "evergreen": .evergreen
            case "cancel": .cancel
            case "renew_once": .renewOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .renew: "renew"
        case .evergreen: "evergreen"
        case .cancel: "cancel"
        case .renewOnce: "renew_once"
        case .other(let value): value
        }
    }
}

extension Chargebee.ContractTerm {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case cancelled
        case terminated
        case other(String)
    }
}

extension Chargebee.ContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}
