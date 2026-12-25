public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayloadIndexInfo: Hashable, Sendable, JSON.Coded {
        public var dataType: Qdrant.PayloadIndexInfo.DataType
        public var points: Int64
        public var params: Qdrant.PayloadIndexInfo.Params?

        public init(dataType: Qdrant.PayloadIndexInfo.DataType, points: Int64, params: Qdrant.PayloadIndexInfo.Params? = nil) {
            self.dataType = dataType
            self.points = points
            self.params = params
        }
    }
}

extension Qdrant.PayloadIndexInfo {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case keyword
        case integer
        case float
        case geo
        case text
        case bool
        case datetime
        case uuid
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "keyword": .keyword
                case "integer": .integer
                case "float": .float
                case "geo": .geo
                case "text": .text
                case "bool": .bool
                case "datetime": .datetime
                case "uuid": .uuid
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .keyword: "keyword"
            case .integer: "integer"
            case .float: "float"
            case .geo: "geo"
            case .text: "text"
            case .bool: "bool"
            case .datetime: "datetime"
            case .uuid: "uuid"
            case .other(let value): value
            }
        }
    }
}

extension Qdrant.PayloadIndexInfo {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.PayloadSchemaParams)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.PayloadSchemaParams.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.PayloadSchemaParams.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
