public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var operationType: String
        public var mimeType: Chargebee.Export.MimeType
        public var status: Chargebee.Export.Status
        public var createdAt: Int64
        public var download: Chargebee.Export.Download?

        public init(id: String, operationType: String, mimeType: Chargebee.Export.MimeType, status: Chargebee.Export.Status, createdAt: Int64, download: Chargebee.Export.Download? = nil) {
            self.id = id
            self.operationType = operationType
            self.mimeType = mimeType
            self.status = status
            self.createdAt = createdAt
            self.download = download
        }
    }
}

extension Chargebee.Export.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pdf": .pdf
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pdf: "pdf"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension Chargebee.Export.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_process": .inProcess
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProcess: "in_process"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Chargebee.Export {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pdf
        case zip
        case other(String)
    }
}

extension Chargebee.Export {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProcess
        case completed
        case failed
        case other(String)
    }
}

extension Chargebee.Export {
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
