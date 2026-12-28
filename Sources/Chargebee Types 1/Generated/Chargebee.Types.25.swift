public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponCode: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var status: Chargebee.CouponCode.Status
        public var couponId: String
        public var couponSetId: String
        public var couponSetName: String

        public init(code: String, status: Chargebee.CouponCode.Status, couponId: String, couponSetId: String, couponSetName: String) {
            self.code = code
            self.status = status
            self.couponId = couponId
            self.couponSetId = couponSetId
            self.couponSetName = couponSetName
        }
    }
}

extension Chargebee.CouponCode.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_redeemed": .notRedeemed
            case "redeemed": .redeemed
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRedeemed: "not_redeemed"
        case .redeemed: "redeemed"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Chargebee.CouponCode {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRedeemed
        case redeemed
        case archived
        case other(String)
    }
}
