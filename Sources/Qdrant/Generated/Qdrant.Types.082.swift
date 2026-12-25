public import JSON

extension Qdrant {
    public enum PayloadSelector: Hashable, Sendable, JSON.Coded {
        indirect case payloadSelectorInclude(Qdrant.PayloadSelectorInclude)
        indirect case payloadSelectorExclude(Qdrant.PayloadSelectorExclude)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["include"]) { return .payloadSelectorInclude(try Qdrant.PayloadSelectorInclude.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["exclude"]) { return .payloadSelectorExclude(try Qdrant.PayloadSelectorExclude.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payloadSelectorInclude(let value): try Qdrant.PayloadSelectorInclude.coder.json(value)
                    case .payloadSelectorExclude(let value): try Qdrant.PayloadSelectorExclude.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
