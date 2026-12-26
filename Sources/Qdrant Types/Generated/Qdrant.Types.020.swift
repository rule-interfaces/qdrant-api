public import Form

extension Qdrant {
    public indirect enum ReadConsistencyForm: Hashable, Sendable, Form.Coded {
        case integer(UInt)
        case choice(Qdrant.ReadConsistencyForm.Choice)
        case other(String)
    }
}

extension Qdrant.ReadConsistencyForm.Choice {
    public var description: String { rawValue }
}

extension Qdrant.ReadConsistencyForm {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt.fields, node) { return .integer(value) }
                if let value = Qdrant.read(Qdrant.ReadConsistencyForm.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt.fields.serialize(value, into: &node)
                case .choice(let value): try Qdrant.ReadConsistencyForm.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension Qdrant.ReadConsistencyForm {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case majority
        case quorum
        case all
    }
}
