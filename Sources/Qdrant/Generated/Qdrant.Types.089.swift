public import JSON

extension Qdrant {
    public enum IdfParams: Hashable, Sendable, JSON.Coded {
        indirect case global(String)
        indirect case idfCorpusParams(Qdrant.IdfCorpusParams)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["corpus"]) { return .idfCorpusParams(try Qdrant.IdfCorpusParams.coder.parse(json: json)) }
                    if json.isString && [.string("global")].contains(json) { return .global(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .global(let value): try String.coder.json(value)
                    case .idfCorpusParams(let value): try Qdrant.IdfCorpusParams.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
