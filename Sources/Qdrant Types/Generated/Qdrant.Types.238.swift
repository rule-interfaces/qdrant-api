public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisabledStemmerParams: Hashable, Sendable, JSON.Coded {
        public let type: Qdrant.DisabledStemmerParams.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: Qdrant.DisabledStemmerParams.TypeValue) {
            self.type = type
        }
    }
}

extension Qdrant.DisabledStemmerParams.TypeValue {
    public var description: String { rawValue }
}

extension Qdrant.DisabledStemmerParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
