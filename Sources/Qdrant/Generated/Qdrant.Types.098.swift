public import JSON
public import JSON_Macros

extension Qdrant {
    public enum OptimizersStatus: Hashable, Sendable, JSON.Coded {
        indirect case ok(String)
        indirect case object(Qdrant.OptimizersStatus.Object)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["error"]) { return .object(try Qdrant.OptimizersStatus.Object.coder.parse(json: json)) }
                    if json.isString && [.string("ok")].contains(json) { return .ok(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .ok(let value): try String.coder.json(value)
                    case .object(let value): try Qdrant.OptimizersStatus.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Qdrant.OptimizersStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var error: String

        public init(error: String) {
            self.error = error
        }
    }
}
