public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointStruct: Hashable, Sendable, JSON.Coded {
        public var id: Qdrant.ExtendedPointId
        public var vector: Qdrant.VectorStruct
        public var payload: Qdrant.PointStruct.Payload?

        public init(id: Qdrant.ExtendedPointId, vector: Qdrant.VectorStruct, payload: Qdrant.PointStruct.Payload? = nil) {
            self.id = id
            self.vector = vector
            self.payload = payload
        }
    }
}

extension Qdrant.PointStruct {
    public enum Payload: Hashable, Sendable, JSON.Coded {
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
