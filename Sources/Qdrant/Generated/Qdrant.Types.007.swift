public import JSON

extension Qdrant {
    public enum PayloadFieldSchema: Hashable, Sendable, JSON.Coded {
        indirect case choice(Qdrant.PayloadFieldSchema.Choice)
        indirect case any(Qdrant.PayloadSchemaParams)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString
                        && [.string("keyword"), .string("integer"), .string("float"), .string("geo"), .string("text"), .string("bool"), .string("datetime"), .string("uuid")].contains(json)
                    {
                        return .choice(try Qdrant.PayloadFieldSchema.Choice.coder.parse(json: json))
                    }
                    if true { return .any(try Qdrant.PayloadSchemaParams.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try Qdrant.PayloadFieldSchema.Choice.coder.json(value)
                    case .any(let value): try Qdrant.PayloadSchemaParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.PayloadFieldSchema {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
