public import Coder
public import Form
import Form_IETF_RFC_4122
public import IETF_RFC_9562

extension Qdrant {
    public indirect enum ExtendedPointIdForm: Hashable, Sendable, Form.Coded {
        case integer(UInt64)
        case text(Coder::Coder.Text<IETF.RFC.`9562`.UUID>)
        case other(String)
    }
}

extension Qdrant.ExtendedPointIdForm {
    public static var fields: Qdrant.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Qdrant.read(UInt64.fields, node) { return .integer(value) }
                if let value = Qdrant.read(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try UInt64.fields.serialize(value, into: &node)
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`9562`.UUID>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}
