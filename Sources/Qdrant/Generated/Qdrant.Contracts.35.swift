public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Qdrant.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Qdrant.API.Metrics.Request.GetQuery) async throws(Qdrant.Failure) -> String
        }
    }
}

extension Qdrant.API.Metrics: HTTP.Interface {}

extension Qdrant.API.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "metrics"
        HTTP.Query.form(Qdrant.API.Metrics.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Qdrant.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Qdrant.Failure.refusal)
    }
}

extension Qdrant.API.Metrics {
    public enum Request {}
}

extension Qdrant.API.Metrics.Request {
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
