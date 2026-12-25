public import JSON

extension Qdrant {
    public enum ShardSnapshotLocation: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textValue(String)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString {
                        do throws(JSON.Error) { return .text(try String.coder.parse(json: json)) } catch {}
                    }
                    if json.isString { return .textValue(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .textValue(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
