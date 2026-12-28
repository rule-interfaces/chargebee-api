public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullExport: Hashable, Sendable, JSON.Coded {
        public var table: String
        public var status: Chargebee.FullExport.Status
        public var exportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var createdAt: Int64
        public var download: Chargebee.FullExport.Download?

        public init(table: String, status: Chargebee.FullExport.Status, exportDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, createdAt: Int64, download: Chargebee.FullExport.Download? = nil) {
            self.table = table
            self.status = status
            self.exportDate = exportDate
            self.createdAt = createdAt
            self.download = download
        }
    }
}

extension Chargebee.FullExport.Status {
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

extension Chargebee.FullExport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProcess
        case completed
        case failed
        case other(String)
    }
}

extension Chargebee.FullExport {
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
