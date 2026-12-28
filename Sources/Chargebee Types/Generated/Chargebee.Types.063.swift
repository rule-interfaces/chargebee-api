public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponCodesDeletedEvent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var occurredAt: Int64
        public var source: String
        public var object: String
        public var apiVersion: String
        public var eventType: String
        public var webhookStatus: String
        public var content: Chargebee.CouponCodesDeletedEvent.Content

        @inline(never)
        public init(id: String, occurredAt: Int64, source: String, object: String, apiVersion: String, eventType: String, webhookStatus: String, content: Chargebee.CouponCodesDeletedEvent.Content) {
            self.id = id
            self.occurredAt = occurredAt
            self.source = source
            self.object = object
            self.apiVersion = apiVersion
            self.eventType = eventType
            self.webhookStatus = webhookStatus
            self.content = content
        }
    }
}

extension Chargebee.CouponCodesDeletedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var coupon: Chargebee.Coupon
        public var couponSet: Chargebee.CouponSet
        public var couponCode: Chargebee.CouponCode

        @inline(never)
        public init(coupon: Chargebee.Coupon, couponSet: Chargebee.CouponSet, couponCode: Chargebee.CouponCode) {
            self.coupon = coupon
            self.couponSet = couponSet
            self.couponCode = couponCode
        }
    }
}
