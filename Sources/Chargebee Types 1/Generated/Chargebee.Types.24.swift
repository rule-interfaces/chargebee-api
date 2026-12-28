public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponSet: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var couponId: String
        public var name: String
        public var totalCount: Int32?
        public var redeemedCount: Int32?
        public var archivedCount: Int32?
        public var metaData: JSON?

        public init(id: String, couponId: String, name: String, totalCount: Int32? = nil, redeemedCount: Int32? = nil, archivedCount: Int32? = nil, metaData: JSON? = nil) {
            self.id = id
            self.couponId = couponId
            self.name = name
            self.totalCount = totalCount
            self.redeemedCount = redeemedCount
            self.archivedCount = archivedCount
            self.metaData = metaData
        }
    }
}
