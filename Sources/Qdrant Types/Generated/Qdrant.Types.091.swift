public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMatrixPair: Hashable, Sendable, JSON.Coded {
        public var a: Qdrant.ExtendedPointId
        public var b: Qdrant.ExtendedPointId
        public var score: Double

        public init(a: Qdrant.ExtendedPointId, b: Qdrant.ExtendedPointId, score: Double) {
            self.a = a
            self.b = b
            self.score = score
        }
    }
}
