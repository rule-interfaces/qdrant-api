public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var ids: [Qdrant.ExtendedPointId]
        public var vectors: Qdrant.BatchVectorStruct
        public var payloads: [Qdrant.Batch.Payloads]?

        public init(ids: [Qdrant.ExtendedPointId], vectors: Qdrant.BatchVectorStruct, payloads: [Qdrant.Batch.Payloads]? = nil) {
            self.ids = ids
            self.vectors = vectors
            self.payloads = payloads
        }
    }
}

extension Qdrant.Batch {
    public enum Payloads: Hashable, Sendable, JSON.Coded {
        indirect case payload(JSON)
        indirect case any(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .payload(try JSON.coder.parse(json: json)) }
                    if true { return .any(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .payload(let value): try JSON.coder.json(value)
                    case .any(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
