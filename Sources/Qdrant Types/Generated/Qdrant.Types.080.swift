public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVectorsOperation: Hashable, Sendable, JSON.Coded {
        public var deleteVectors: Qdrant.DeleteVectors

        public init(deleteVectors: Qdrant.DeleteVectors) {
            self.deleteVectors = deleteVectors
        }
    }
}
