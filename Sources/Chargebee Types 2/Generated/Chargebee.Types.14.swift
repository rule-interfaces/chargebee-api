public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentReferenceNumber: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.PaymentReferenceNumber.TypeValue
        public var number: String
        public var invoiceId: String?

        public init(id: String, type: Chargebee.PaymentReferenceNumber.TypeValue, number: String, invoiceId: String? = nil) {
            self.id = id
            self.type = type
            self.number = number
            self.invoiceId = invoiceId
        }
    }
}

extension Chargebee.PaymentReferenceNumber.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kid": .kid
            case "ocr": .ocr
            case "frn": .frn
            case "fik": .fik
            case "swiss_reference": .swissReference
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kid: "kid"
        case .ocr: "ocr"
        case .frn: "frn"
        case .fik: "fik"
        case .swissReference: "swiss_reference"
        case .other(let value): value
        }
    }
}

extension Chargebee.PaymentReferenceNumber {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kid
        case ocr
        case frn
        case fik
        case swissReference
        case other(String)
    }
}
