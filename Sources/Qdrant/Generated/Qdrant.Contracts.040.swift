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

extension QdrantContracts.API.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Telemetry: Telemetry.Interface, Sendable {
        public protocol Interface {
            func get(_ query: QdrantContracts.API.Cluster.Telemetry.Request.GetQuery) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Telemetry.Reply.Get
        }
    }
}

extension QdrantContracts.API.Cluster.Telemetry: HTTP.Interface {}

extension QdrantContracts.API.Cluster.Telemetry.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "cluster/telemetry"
        HTTP.Query.form(QdrantContracts.API.Cluster.Telemetry.Request.GetQuery.self)
    }
}

extension QdrantContracts.API.Cluster.Telemetry {
    public enum Request {}
}

extension QdrantContracts.API.Cluster.Telemetry.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var detailsLevel: Int64?
        public var timeout: Int64?

        public init(detailsLevel: Int64? = nil, timeout: Int64? = nil) {
            self.detailsLevel = detailsLevel
            self.timeout = timeout
        }
    }
}

extension QdrantContracts.API.Cluster.Telemetry {
    public enum Reply {}
}

extension QdrantContracts.API.Cluster.Telemetry.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usage: QdrantContracts.API.Cluster.Telemetry.Reply.Get.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.DistributedTelemetryData?

        public init(usage: QdrantContracts.API.Cluster.Telemetry.Reply.Get.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.DistributedTelemetryData? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension QdrantContracts.API.Cluster.Telemetry.Reply.Get.Usage {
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

extension QdrantContracts.API.Cluster.Telemetry.Reply.Get {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
    }
}
