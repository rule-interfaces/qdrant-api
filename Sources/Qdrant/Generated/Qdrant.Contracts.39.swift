public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Qdrant.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issues: Issues.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Qdrant.Failure) -> JSON
            func delete() async throws(Qdrant.Failure) -> Qdrant.API.Issues.Reply.Delete
        }
    }
}

extension Qdrant.API.Issues: HTTP.Interface {}

extension Qdrant.API.Issues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "issues"
    }
}

extension Qdrant.API.Issues.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "issues"
    }
}

extension Qdrant.API.Issues {
    public enum Reply {}
}

extension Qdrant.API.Issues.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Issues.Reply.Delete.Usage?
        public var time: Double?
        public var status: String?
        public var result: Bool?

        public init(usage: Qdrant.API.Issues.Reply.Delete.Usage? = nil, time: Double? = nil, status: String? = nil, result: Bool? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Issues.Reply.Delete {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case usage(Qdrant.Usage)
        indirect case any(JSON)
        case other(JSON)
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
}
