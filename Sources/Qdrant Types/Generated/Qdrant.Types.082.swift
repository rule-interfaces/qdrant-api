public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryBatchError: Hashable, Sendable, JSON.Coded {
        public var code: Qdrant.QueryBatchError.Code
        public var message: String
        public var pointId: Qdrant.QueryBatchError.PointId?

        public init(code: Qdrant.QueryBatchError.Code, message: String, pointId: Qdrant.QueryBatchError.PointId? = nil) {
            self.code = code
            self.message = message
            self.pointId = pointId
        }
    }
}

extension Qdrant.QueryBatchError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "point_not_found": .pointNotFound
            case "not_found": .notFound
            case "bad_request": .badRequest
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointNotFound: "point_not_found"
        case .notFound: "not_found"
        case .badRequest: "bad_request"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Qdrant.QueryBatchError.PointId {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .extendedPointId(try Qdrant.ExtendedPointId.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .extendedPointId(let value): try Qdrant.ExtendedPointId.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.QueryBatchError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointNotFound
        case notFound
        case badRequest
        case other
        case otherValue(String)
    }
}

extension Qdrant.QueryBatchError {
    public enum PointId: Hashable, Sendable, JSON.Coded {
        indirect case extendedPointId(Qdrant.ExtendedPointId)
        indirect case any(JSON)
        case other(JSON)
    }
}
