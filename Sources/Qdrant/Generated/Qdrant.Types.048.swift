public import JSON

extension Qdrant {
    public enum QuantizationConfigDiff: Hashable, Sendable, JSON.Coded {
        indirect case scalarQuantization(Qdrant.ScalarQuantization)
        indirect case productQuantization(Qdrant.ProductQuantization)
        indirect case binaryQuantization(Qdrant.BinaryQuantization)
        indirect case turboQuantization(Qdrant.TurboQuantization)
        indirect case disabled(String)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["scalar"]) { return .scalarQuantization(try Qdrant.ScalarQuantization.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["product"]) { return .productQuantization(try Qdrant.ProductQuantization.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["binary"]) { return .binaryQuantization(try Qdrant.BinaryQuantization.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["turbo"]) { return .turboQuantization(try Qdrant.TurboQuantization.coder.parse(json: json)) }
                    if json.isString && [.string("Disabled")].contains(json) { return .disabled(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .scalarQuantization(let value): try Qdrant.ScalarQuantization.coder.json(value)
                    case .productQuantization(let value): try Qdrant.ProductQuantization.coder.json(value)
                    case .binaryQuantization(let value): try Qdrant.BinaryQuantization.coder.json(value)
                    case .turboQuantization(let value): try Qdrant.TurboQuantization.coder.json(value)
                    case .disabled(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
