public import JSON

extension Qdrant {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case fieldCondition(Qdrant.FieldCondition)
        indirect case isEmptyCondition(Qdrant.IsEmptyCondition)
        indirect case isNullCondition(Qdrant.IsNullCondition)
        indirect case hasIdCondition(Qdrant.HasIdCondition)
        indirect case hasVectorCondition(Qdrant.HasVectorCondition)
        indirect case sliceCondition(Qdrant.SliceCondition)
        indirect case nestedCondition(Qdrant.NestedCondition)
        indirect case filter(Qdrant.Filter)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["key"]) { return .fieldCondition(try Qdrant.FieldCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["is_empty"]) { return .isEmptyCondition(try Qdrant.IsEmptyCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["is_null"]) { return .isNullCondition(try Qdrant.IsNullCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["has_id"]) { return .hasIdCondition(try Qdrant.HasIdCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["has_vector"]) { return .hasVectorCondition(try Qdrant.HasVectorCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["slice"]) { return .sliceCondition(try Qdrant.SliceCondition.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["nested"]) { return .nestedCondition(try Qdrant.NestedCondition.coder.parse(json: json)) }
                    if json.isObject { return .filter(try Qdrant.Filter.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .fieldCondition(let value): try Qdrant.FieldCondition.coder.json(value)
                    case .isEmptyCondition(let value): try Qdrant.IsEmptyCondition.coder.json(value)
                    case .isNullCondition(let value): try Qdrant.IsNullCondition.coder.json(value)
                    case .hasIdCondition(let value): try Qdrant.HasIdCondition.coder.json(value)
                    case .hasVectorCondition(let value): try Qdrant.HasVectorCondition.coder.json(value)
                    case .sliceCondition(let value): try Qdrant.SliceCondition.coder.json(value)
                    case .nestedCondition(let value): try Qdrant.NestedCondition.coder.json(value)
                    case .filter(let value): try Qdrant.Filter.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
