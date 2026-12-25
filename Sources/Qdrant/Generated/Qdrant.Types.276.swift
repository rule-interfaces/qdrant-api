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

extension Qdrant.TextQueryInput {
    public enum Scoring: Hashable, Sendable, JSON.Coded {
        indirect case any(Qdrant.Bm25Scoring)
        indirect case anyValue(JSON)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true {
                        do throws(JSON.Error) { return .any(try Qdrant.Bm25Scoring.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try JSON.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try Qdrant.Bm25Scoring.coder.json(value)
                    case .anyValue(let value): try JSON.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
