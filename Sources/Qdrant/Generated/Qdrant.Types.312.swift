public import JSON

extension Qdrant {
    public enum SparseIndexType: Hashable, Sendable, JSON.Coded {
        indirect case mutableRam(String)
        indirect case immutableRam(String)
        indirect case mmap(String)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("MutableRam")].contains(json) { return .mutableRam(try String.coder.parse(json: json)) }
                    if json.isString && [.string("ImmutableRam")].contains(json) { return .immutableRam(try String.coder.parse(json: json)) }
                    if json.isString && [.string("Mmap")].contains(json) { return .mmap(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .mutableRam(let value): try String.coder.json(value)
                    case .immutableRam(let value): try String.coder.json(value)
                    case .mmap(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
