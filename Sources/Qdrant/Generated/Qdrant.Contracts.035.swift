public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Qdrant_Types

extension QdrantContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: QdrantContracts.API.Metrics.Request.GetQuery) async throws(Qdrant.Failure) -> String
        }
    }
}

extension QdrantContracts.API.Metrics: HTTP.Interface {}

extension QdrantContracts.API.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "metrics"
        HTTP.Query.form(QdrantContracts.API.Metrics.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Qdrant.Failure.refusal)
    }
}

extension QdrantContracts.API.Metrics {
    public enum Request {}
}

extension QdrantContracts.API.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var anonymize: Bool?
        public var perCollection: Bool?
        public var timeout: Int64?

        public init(anonymize: Bool? = nil, perCollection: Bool? = nil, timeout: Int64? = nil) {
            self.anonymize = anonymize
            self.perCollection = perCollection
            self.timeout = timeout
        }
    }
}
