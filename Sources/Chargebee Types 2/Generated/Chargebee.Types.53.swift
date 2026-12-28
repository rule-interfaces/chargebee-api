public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferFulfillment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var personalizedOfferId: String
        public var optionId: String
        public var processingType: Chargebee.OfferFulfillment.ProcessingType
        public var status: Chargebee.OfferFulfillment.Status
        public var createdAt: Int64
        public var redirectUrl: String?
        public var failedAt: Int64?
        public var completedAt: Int64?
        public var error: Chargebee.OfferFulfillment.Error?

        public init(
            id: String,
            personalizedOfferId: String,
            optionId: String,
            processingType: Chargebee.OfferFulfillment.ProcessingType,
            status: Chargebee.OfferFulfillment.Status,
            createdAt: Int64,
            redirectUrl: String? = nil,
            failedAt: Int64? = nil,
            completedAt: Int64? = nil,
            error: Chargebee.OfferFulfillment.Error? = nil
        ) {
            self.id = id
            self.personalizedOfferId = personalizedOfferId
            self.optionId = optionId
            self.processingType = processingType
            self.status = status
            self.createdAt = createdAt
            self.redirectUrl = redirectUrl
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.error = error
        }
    }
}

extension Chargebee.OfferFulfillment.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing_update": .billingUpdate
            case "checkout": .checkout
            case "url_redirect": .urlRedirect
            case "webhook": .webhook
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingUpdate: "billing_update"
        case .checkout: "checkout"
        case .urlRedirect: "url_redirect"
        case .webhook: "webhook"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Chargebee.OfferFulfillment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.OfferFulfillment.Error.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "billing_update_failed": .billingUpdateFailed
            case "checkout_abandoned": .checkoutAbandoned
            case "external_fulfillment_failed": .externalFulfillmentFailed
            case "internal_error": .internalError
            case "fulfillment_expired": .fulfillmentExpired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billingUpdateFailed: "billing_update_failed"
        case .checkoutAbandoned: "checkout_abandoned"
        case .externalFulfillmentFailed: "external_fulfillment_failed"
        case .internalError: "internal_error"
        case .fulfillmentExpired: "fulfillment_expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.OfferFulfillment.Error {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingUpdateFailed
        case checkoutAbandoned
        case externalFulfillmentFailed
        case internalError
        case fulfillmentExpired
        case other(String)
    }
}

extension Chargebee.OfferFulfillment {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billingUpdate
        case checkout
        case urlRedirect
        case webhook
        case email
        case other(String)
    }
}

extension Chargebee.OfferFulfillment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Chargebee.OfferFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Chargebee.OfferFulfillment.Error.Code
        public var message: String

        public init(code: Chargebee.OfferFulfillment.Error.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}
