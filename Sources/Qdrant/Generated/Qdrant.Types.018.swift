public import JSON

extension Qdrant {
    public enum UpdateOperation: Hashable, Sendable, JSON.Coded {
        indirect case upsertOperation(Qdrant.UpsertOperation)
        indirect case deleteOperation(Qdrant.DeleteOperation)
        indirect case setPayloadOperation(Qdrant.SetPayloadOperation)
        indirect case overwritePayloadOperation(Qdrant.OverwritePayloadOperation)
        indirect case deletePayloadOperation(Qdrant.DeletePayloadOperation)
        indirect case clearPayloadOperation(Qdrant.ClearPayloadOperation)
        indirect case updateVectorsOperation(Qdrant.UpdateVectorsOperation)
        indirect case deleteVectorsOperation(Qdrant.DeleteVectorsOperation)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["upsert"]) { return .upsertOperation(try Qdrant.UpsertOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["delete"]) { return .deleteOperation(try Qdrant.DeleteOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["set_payload"]) { return .setPayloadOperation(try Qdrant.SetPayloadOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["overwrite_payload"]) { return .overwritePayloadOperation(try Qdrant.OverwritePayloadOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["delete_payload"]) { return .deletePayloadOperation(try Qdrant.DeletePayloadOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["clear_payload"]) { return .clearPayloadOperation(try Qdrant.ClearPayloadOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["update_vectors"]) { return .updateVectorsOperation(try Qdrant.UpdateVectorsOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["delete_vectors"]) { return .deleteVectorsOperation(try Qdrant.DeleteVectorsOperation.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .upsertOperation(let value): try Qdrant.UpsertOperation.coder.json(value)
                    case .deleteOperation(let value): try Qdrant.DeleteOperation.coder.json(value)
                    case .setPayloadOperation(let value): try Qdrant.SetPayloadOperation.coder.json(value)
                    case .overwritePayloadOperation(let value): try Qdrant.OverwritePayloadOperation.coder.json(value)
                    case .deletePayloadOperation(let value): try Qdrant.DeletePayloadOperation.coder.json(value)
                    case .clearPayloadOperation(let value): try Qdrant.ClearPayloadOperation.coder.json(value)
                    case .updateVectorsOperation(let value): try Qdrant.UpdateVectorsOperation.coder.json(value)
                    case .deleteVectorsOperation(let value): try Qdrant.DeleteVectorsOperation.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
