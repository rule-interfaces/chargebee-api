public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeMachine: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var timeTravelStatus: Chargebee.TimeMachine.TimeTravelStatus
        public var genesisTime: Int64
        public var destinationTime: Int64
        public var failureCode: String?
        public var failureReason: String?
        public var errorJson: String?

        public init(
            name: String,
            timeTravelStatus: Chargebee.TimeMachine.TimeTravelStatus,
            genesisTime: Int64,
            destinationTime: Int64,
            failureCode: String? = nil,
            failureReason: String? = nil,
            errorJson: String? = nil
        ) {
            self.name = name
            self.timeTravelStatus = timeTravelStatus
            self.genesisTime = genesisTime
            self.destinationTime = destinationTime
            self.failureCode = failureCode
            self.failureReason = failureReason
            self.errorJson = errorJson
        }
    }
}

extension Chargebee.TimeMachine.TimeTravelStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_enabled": .notEnabled
            case "in_progress": .inProgress
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notEnabled: "not_enabled"
        case .inProgress: "in_progress"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.TimeMachine {
    public enum TimeTravelStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notEnabled
        case inProgress
        case succeeded
        case failed
        case other(String)
    }
}
