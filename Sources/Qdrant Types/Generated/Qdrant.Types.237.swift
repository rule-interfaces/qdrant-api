public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextScoringParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.TextScoringParams.TypeValue

        public init() {
            self.type = .bm25
        }

        private init(type: Qdrant.TextScoringParams.TypeValue) {
            self.type = type
        }
    }
}

extension Qdrant.TextScoringParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.TextScoringParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bm25
    }
}
