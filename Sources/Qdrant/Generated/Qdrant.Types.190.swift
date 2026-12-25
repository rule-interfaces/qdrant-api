public import JSON

extension Qdrant {
    public enum LowMemoryMode: Hashable, Sendable, JSON.Coded {
        indirect case disabled(String)
        indirect case noResident(String)
        indirect case noPopulate(String)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("disabled")].contains(json) { return .disabled(try String.coder.parse(json: json)) }
                    if json.isString && [.string("no_resident")].contains(json) { return .noResident(try String.coder.parse(json: json)) }
                    if json.isString && [.string("no_populate")].contains(json) { return .noPopulate(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .disabled(let value): try String.coder.json(value)
                    case .noResident(let value): try String.coder.json(value)
                    case .noPopulate(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
