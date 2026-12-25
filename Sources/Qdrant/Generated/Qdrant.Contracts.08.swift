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

extension Qdrant.API.Collections {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            func replace(
                collectionName: String,
                _ query: Qdrant.API.Collections.Index.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Index.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Index.Reply.Replace
            func delete(collectionName: String, fieldName: String, _ query: Qdrant.API.Collections.Index.Request.DeleteQuery) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Index.Reply.Delete
        }
    }
}

extension Qdrant.API.Collections.Index: HTTP.Interface {}

extension Qdrant.API.Collections.Index.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "collections"
        \.collectionName
        "index"
        HTTP.Query.form(Qdrant.API.Collections.Index.Request.ReplaceQuery.self)
        HTTP.Body.json(Qdrant.API.Collections.Index.Request.Replace.self)
    }
}

extension Qdrant.API.Collections.Index.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "collections"
        \.collectionName
        "index"
        \.fieldName
        HTTP.Query.form(Qdrant.API.Collections.Index.Request.DeleteQuery.self)
    }
}

extension Qdrant.API.Collections.Index {
    public enum Request {}
}

extension Qdrant.API.Collections.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: Qdrant.API.Collections.Index.Request.ReplaceQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: Qdrant.API.Collections.Index.Request.ReplaceQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var fieldName: String
        public var fieldSchema: Qdrant.API.Collections.Index.Request.Replace.FieldSchema?

        public init(fieldName: String, fieldSchema: Qdrant.API.Collections.Index.Request.Replace.FieldSchema? = nil) {
            self.fieldName = fieldName
            self.fieldSchema = fieldSchema
        }
    }
}

extension Qdrant.API.Collections.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var wait: Bool?
        public var ordering: Qdrant.API.Collections.Index.Request.DeleteQuery.Ordering?
        public var timeout: Int64?

        public init(wait: Bool? = nil, ordering: Qdrant.API.Collections.Index.Request.DeleteQuery.Ordering? = nil, timeout: Int64? = nil) {
            self.wait = wait
            self.ordering = ordering
            self.timeout = timeout
        }
    }
}

extension Qdrant.API.Collections.Index {
    public enum Reply {}
}

extension Qdrant.API.Collections.Index.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Index.Reply.Replace.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: Qdrant.API.Collections.Index.Reply.Replace.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Index.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var usage: Qdrant.API.Collections.Index.Reply.Delete.Usage?
        public var time: Double?
        public var status: String?
        public var result: Qdrant.UpdateResult?

        public init(usage: Qdrant.API.Collections.Index.Reply.Delete.Usage? = nil, time: Double? = nil, status: String? = nil, result: Qdrant.UpdateResult? = nil) {
            self.usage = usage
            self.time = time
            self.status = status
            self.result = result
        }
    }
}

extension Qdrant.API.Collections.Index.Request.ReplaceQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded {
        case weak
        case medium
        case strong
    }
}

extension Qdrant.API.Collections.Index.Request.Replace {
    public enum FieldSchema: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.PayloadFieldSchema)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.PayloadFieldSchema.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.PayloadFieldSchema.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.API.Collections.Index.Reply.Replace {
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

extension Qdrant.API.Collections.Index.Request.DeleteQuery {
    public enum Ordering: String, Hashable, Sendable, Form.Coded {
        case weak
        case medium
        case strong
    }
}

extension Qdrant.API.Collections.Index.Reply.Delete {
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
