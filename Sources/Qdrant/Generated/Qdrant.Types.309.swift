public import JSON

extension Qdrant {
    public enum VectorStorageType: Hashable, Sendable, JSON.Coded {
        indirect case memory(String)
        indirect case mmap(String)
        indirect case chunkedMmap(String)
        indirect case inRamChunkedMmap(String)
        indirect case inRamMmap(String)
        indirect case graphInline(String)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("Memory")].contains(json) { return .memory(try String.coder.parse(json: json)) }
                    if json.isString && [.string("Mmap")].contains(json) { return .mmap(try String.coder.parse(json: json)) }
                    if json.isString && [.string("ChunkedMmap")].contains(json) { return .chunkedMmap(try String.coder.parse(json: json)) }
                    if json.isString && [.string("InRamChunkedMmap")].contains(json) { return .inRamChunkedMmap(try String.coder.parse(json: json)) }
                    if json.isString && [.string("InRamMmap")].contains(json) { return .inRamMmap(try String.coder.parse(json: json)) }
                    if json.isString && [.string("GraphInline")].contains(json) { return .graphInline(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .memory(let value): try String.coder.json(value)
                    case .mmap(let value): try String.coder.json(value)
                    case .chunkedMmap(let value): try String.coder.json(value)
                    case .inRamChunkedMmap(let value): try String.coder.json(value)
                    case .inRamMmap(let value): try String.coder.json(value)
                    case .graphInline(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
