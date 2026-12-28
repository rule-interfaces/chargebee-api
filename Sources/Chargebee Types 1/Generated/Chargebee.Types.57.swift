public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImpactedItem: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var items: [JSON]?
        public var download: Chargebee.ImpactedItem.Download?

        public init(count: Int32? = nil, items: [JSON]? = nil, download: Chargebee.ImpactedItem.Download? = nil) {
            self.count = count
            self.items = items
            self.download = download
        }
    }
}

extension Chargebee.ImpactedItem {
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
