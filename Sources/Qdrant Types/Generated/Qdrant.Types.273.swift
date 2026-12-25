public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextQueryInput: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var scoring: Qdrant.TextQueryInput.Scoring?

        public init(query: String, scoring: Qdrant.TextQueryInput.Scoring? = nil) {
            self.query = query
            self.scoring = scoring
        }
    }
}

extension Qdrant.TextQueryInput.Scoring {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .textQueryScoring(try Qdrant.Bm25Scoring.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textQueryScoring(let value): try Qdrant.Bm25Scoring.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.TextQueryInput {
    public enum Scoring: Hashable, Sendable, JSON.Coded {
        indirect case textQueryScoring(Qdrant.Bm25Scoring)
        indirect case any(JSON)
        case other(JSON)
    }
}
