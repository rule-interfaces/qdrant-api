public import JSON
public import JSON_Macros

extension Qdrant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var model: String
        public var options: Qdrant.Document.Options?

        public init(text: String, model: String, options: Qdrant.Document.Options? = nil) {
            self.text = text
            self.model = model
            self.options = options
        }
    }
}

extension Qdrant.Document.Options {
    public static var coder: Qdrant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .documentOptions(try Qdrant.DocumentOptions.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .documentOptions(let value): try Qdrant.DocumentOptions.coder.json(value)
                case .any(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Qdrant.Document {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case documentOptions(Qdrant.DocumentOptions)
        indirect case any(JSON)
        case other(JSON)
    }
}
