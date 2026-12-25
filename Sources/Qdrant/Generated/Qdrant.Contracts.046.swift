public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Qdrant_Types

extension QdrantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quotas: Quotas.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Quotas.Reply.Get
            func replace(
                _ query: QdrantContracts.API.Quotas.Request.ReplaceQuery,
                _ request: QdrantContracts.API.Quotas.Request.Replace
            ) async throws(Qdrant.Failure) -> QdrantContracts.API.Quotas.Reply.Replace
        }
    }
}

extension QdrantContracts.API.Quotas: HTTP.Interface {}

extension QdrantContracts.API.Quotas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "quotas"
    }
}

extension QdrantContracts.API.Quotas.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "quotas"
        HTTP.Query.form(QdrantContracts.API.Quotas.Request.ReplaceQuery.self)
        HTTP.Body.json(QdrantContracts.API.Quotas.Request.Replace.self)
    }
}

extension QdrantContracts.API.Quotas {
    public enum Request {}
}

extension QdrantContracts.API.Quotas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?

        public init(wait: Bool? = nil) {
            self.wait = wait
        }
    }
}

extension QdrantContracts.API.Quotas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxResidentMemoryPercent: Int64?
        public var maxDiskUsagePercent: Int64?
        public var releaseMarginPercent: Int64?

        public init(enabled: Bool? = nil, maxResidentMemoryPercent: Int64? = nil, maxDiskUsagePercent: Int64? = nil, releaseMarginPercent: Int64? = nil) {
            self.enabled = enabled
            self.maxResidentMemoryPercent = maxResidentMemoryPercent
            self.maxDiskUsagePercent = maxDiskUsagePercent
            self.releaseMarginPercent = releaseMarginPercent
        }
    }
}

extension QdrantContracts.API.Quotas {
    public enum Reply {}
}

extension QdrantContracts.API.Quotas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Quotas.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.QuotaStatus?

        public init(usage: QdrantContracts.API.Quotas.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.QuotaStatus? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Quotas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Quotas.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: QdrantContracts.API.Quotas.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Quotas.Reply.Get.Usage {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .usage(try Qdrant.Usage.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .usage(let value): try Qdrant.Usage.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Quotas.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}

extension QdrantContracts.API.Quotas.Reply.Replace.Usage {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .usage(try Qdrant.Usage.coder.parse(json: json)) }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .usage(let value): try Qdrant.Usage.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension QdrantContracts.API.Quotas.Reply.Replace {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
