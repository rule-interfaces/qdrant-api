public import JSON

extension Qdrant {
    public enum PayloadSchemaParams: Hashable, Sendable, JSON.Coded {
        indirect case keywordIndexParams(Qdrant.KeywordIndexParams)
        indirect case integerIndexParams(Qdrant.IntegerIndexParams)
        indirect case floatIndexParams(Qdrant.FloatIndexParams)
        indirect case geoIndexParams(Qdrant.GeoIndexParams)
        indirect case textIndexParams(Qdrant.TextIndexParams)
        indirect case boolIndexParams(Qdrant.BoolIndexParams)
        indirect case datetimeIndexParams(Qdrant.DatetimeIndexParams)
        indirect case uuidIndexParams(Qdrant.UuidIndexParams)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("keyword") { return .keywordIndexParams(try Qdrant.KeywordIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("integer") { return .integerIndexParams(try Qdrant.IntegerIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("float") { return .floatIndexParams(try Qdrant.FloatIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("geo") { return .geoIndexParams(try Qdrant.GeoIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .textIndexParams(try Qdrant.TextIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("bool") { return .boolIndexParams(try Qdrant.BoolIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("datetime") { return .datetimeIndexParams(try Qdrant.DatetimeIndexParams.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("uuid") { return .uuidIndexParams(try Qdrant.UuidIndexParams.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .keywordIndexParams(let value): try Qdrant.KeywordIndexParams.coder.json(value)
                    case .integerIndexParams(let value): try Qdrant.IntegerIndexParams.coder.json(value)
                    case .floatIndexParams(let value): try Qdrant.FloatIndexParams.coder.json(value)
                    case .geoIndexParams(let value): try Qdrant.GeoIndexParams.coder.json(value)
                    case .textIndexParams(let value): try Qdrant.TextIndexParams.coder.json(value)
                    case .boolIndexParams(let value): try Qdrant.BoolIndexParams.coder.json(value)
                    case .datetimeIndexParams(let value): try Qdrant.DatetimeIndexParams.coder.json(value)
                    case .uuidIndexParams(let value): try Qdrant.UuidIndexParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
