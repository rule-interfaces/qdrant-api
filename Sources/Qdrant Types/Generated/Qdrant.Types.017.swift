public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointVectors: Hashable, Sendable, JSON.Coded {
        public var id: Qdrant.ExtendedPointId
        public var vector: Qdrant.VectorStruct

        public init(id: Qdrant.ExtendedPointId, vector: Qdrant.VectorStruct) {
            self.id = id
            self.vector = vector
        }
    }
}
