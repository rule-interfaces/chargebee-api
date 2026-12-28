public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordedPurchase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var appId: String
        public var source: Chargebee.RecordedPurchase.Source
        public var status: Chargebee.RecordedPurchase.Status
        public var createdAt: Int64
        public var omnichannelTransactionId: String?
        public var resourceVersion: Int64?
        public var linkedOmnichannelSubscriptions: [Chargebee.RecordedPurchase.LinkedOmnichannelSubscriptions]?
        public var linkedOmnichannelOneTimeOrders: [Chargebee.RecordedPurchase.LinkedOmnichannelOneTimeOrders]?
        public var errorDetail: Chargebee.RecordedPurchase.ErrorDetail?

        public init(
            id: String,
            customerId: String,
            appId: String,
            source: Chargebee.RecordedPurchase.Source,
            status: Chargebee.RecordedPurchase.Status,
            createdAt: Int64,
            omnichannelTransactionId: String? = nil,
            resourceVersion: Int64? = nil,
            linkedOmnichannelSubscriptions: [Chargebee.RecordedPurchase.LinkedOmnichannelSubscriptions]? = nil,
            linkedOmnichannelOneTimeOrders: [Chargebee.RecordedPurchase.LinkedOmnichannelOneTimeOrders]? = nil,
            errorDetail: Chargebee.RecordedPurchase.ErrorDetail? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.appId = appId
            self.source = source
            self.status = status
            self.createdAt = createdAt
            self.omnichannelTransactionId = omnichannelTransactionId
            self.resourceVersion = resourceVersion
            self.linkedOmnichannelSubscriptions = linkedOmnichannelSubscriptions
            self.linkedOmnichannelOneTimeOrders = linkedOmnichannelOneTimeOrders
            self.errorDetail = errorDetail
        }
    }
}

extension Chargebee.RecordedPurchase.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_app_store": .appleAppStore
            case "google_play_store": .googlePlayStore
            case "roku": .roku
            case "amazon_app_store": .amazonAppStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appleAppStore: "apple_app_store"
        case .googlePlayStore: "google_play_store"
        case .roku: "roku"
        case .amazonAppStore: "amazon_app_store"
        case .other(let value): value
        }
    }
}

extension Chargebee.RecordedPurchase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_process": .inProcess
            case "completed": .completed
            case "failed": .failed
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProcess: "in_process"
        case .completed: "completed"
        case .failed: "failed"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Chargebee.RecordedPurchase {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appleAppStore
        case googlePlayStore
        case roku
        case amazonAppStore
        case other(String)
    }
}

extension Chargebee.RecordedPurchase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProcess
        case completed
        case failed
        case ignored
        case other(String)
    }
}

extension Chargebee.RecordedPurchase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelSubscriptions: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscriptionId: String?

        public init(omnichannelSubscriptionId: String? = nil) {
            self.omnichannelSubscriptionId = omnichannelSubscriptionId
        }
    }
}

extension Chargebee.RecordedPurchase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOmnichannelOneTimeOrders: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrderId: String?

        public init(omnichannelOneTimeOrderId: String? = nil) {
            self.omnichannelOneTimeOrderId = omnichannelOneTimeOrderId
        }
    }
}

extension Chargebee.RecordedPurchase {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String?

        public init(errorMessage: String? = nil) {
            self.errorMessage = errorMessage
        }
    }
}
