public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextQuery: Hashable, Sendable, JSON.Coded {
        public var text: Qdrant.TextInterface

        public init(text: Qdrant.TextInterface) {
            self.text = text
        }
    }
}

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdfCorpusParams: Hashable, Sendable, JSON.Coded {
        public var corpus: Qdrant.Filter

        public init(corpus: Qdrant.Filter) {
            self.corpus = corpus
        }
    }
}
