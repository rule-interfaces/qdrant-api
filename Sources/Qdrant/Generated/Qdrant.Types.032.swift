public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMatrixOffsetsResponse: Hashable, Sendable, JSON.Coded {
        public var offsetsRow: [Int64]
        public var offsetsCol: [Int64]
        public var scores: [Double]
        public var ids: [Qdrant.ExtendedPointId]

        public init(offsetsRow: [Int64], offsetsCol: [Int64], scores: [Double], ids: [Qdrant.ExtendedPointId]) {
            self.offsetsRow = offsetsRow
            self.offsetsCol = offsetsCol
            self.scores = scores
            self.ids = ids
        }
    }
}
