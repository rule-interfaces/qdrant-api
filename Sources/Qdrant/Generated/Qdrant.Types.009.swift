public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectionExistence: Hashable, Sendable, JSON.Coded {
        public var exists: Bool

        public init(exists: Bool) {
            self.exists = exists
        }
    }
}

extension Qdrant {
    public enum VectorNameConfig: Hashable, Sendable, JSON.Coded {
        indirect case denseVectorNameConfig(Qdrant.DenseVectorNameConfig)
        indirect case sparseVectorNameConfig(Qdrant.SparseVectorNameConfig)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["dense"]) { return .denseVectorNameConfig(try Qdrant.DenseVectorNameConfig.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["sparse"]) { return .sparseVectorNameConfig(try Qdrant.SparseVectorNameConfig.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .denseVectorNameConfig(let value): try Qdrant.DenseVectorNameConfig.coder.json(value)
                    case .sparseVectorNameConfig(let value): try Qdrant.SparseVectorNameConfig.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
