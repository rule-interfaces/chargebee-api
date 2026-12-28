public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactedItemPrice: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var itemPrices: [JSON]?
        public var download: Chargebee.ImpactedItemPrice.Download?

        public init(count: Int32? = nil, itemPrices: [JSON]? = nil, download: Chargebee.ImpactedItemPrice.Download? = nil) {
            self.count = count
            self.itemPrices = itemPrices
            self.download = download
        }
    }
}

extension Chargebee.ImpactedItemPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Download: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String
        public var validTill: Int64
        public var mimeType: String?

        public init(downloadUrl: String, validTill: Int64, mimeType: String? = nil) {
            self.downloadUrl = downloadUrl
            self.validTill = validTill
            self.mimeType = mimeType
        }
    }
}
