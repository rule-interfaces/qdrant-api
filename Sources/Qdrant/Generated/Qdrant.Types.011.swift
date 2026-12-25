public import JSON

extension Qdrant {
    public enum ClusterOperations: Hashable, Sendable, JSON.Coded {
        indirect case moveShardOperation(Qdrant.MoveShardOperation)
        indirect case replicateShardOperation(Qdrant.ReplicateShardOperation)
        indirect case abortTransferOperation(Qdrant.AbortTransferOperation)
        indirect case dropReplicaOperation(Qdrant.DropReplicaOperation)
        indirect case createShardingKeyOperation(Qdrant.CreateShardingKeyOperation)
        indirect case dropShardingKeyOperation(Qdrant.DropShardingKeyOperation)
        indirect case restartTransferOperation(Qdrant.RestartTransferOperation)
        indirect case startReshardingOperation(Qdrant.StartReshardingOperation)
        indirect case abortReshardingOperation(Qdrant.AbortReshardingOperation)
        indirect case replicatePointsOperation(Qdrant.ReplicatePointsOperation)
        case other(JSON)
        public static var coder: Qdrant.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && Qdrant.has(json, ["move_shard"]) { return .moveShardOperation(try Qdrant.MoveShardOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["replicate_shard"]) { return .replicateShardOperation(try Qdrant.ReplicateShardOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["abort_transfer"]) { return .abortTransferOperation(try Qdrant.AbortTransferOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["drop_replica"]) { return .dropReplicaOperation(try Qdrant.DropReplicaOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["create_sharding_key"]) { return .createShardingKeyOperation(try Qdrant.CreateShardingKeyOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["drop_sharding_key"]) { return .dropShardingKeyOperation(try Qdrant.DropShardingKeyOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["restart_transfer"]) { return .restartTransferOperation(try Qdrant.RestartTransferOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["start_resharding"]) { return .startReshardingOperation(try Qdrant.StartReshardingOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["abort_resharding"]) { return .abortReshardingOperation(try Qdrant.AbortReshardingOperation.coder.parse(json: json)) }
                    if json.isObject && Qdrant.has(json, ["replicate_points"]) { return .replicatePointsOperation(try Qdrant.ReplicatePointsOperation.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .moveShardOperation(let value): try Qdrant.MoveShardOperation.coder.json(value)
                    case .replicateShardOperation(let value): try Qdrant.ReplicateShardOperation.coder.json(value)
                    case .abortTransferOperation(let value): try Qdrant.AbortTransferOperation.coder.json(value)
                    case .dropReplicaOperation(let value): try Qdrant.DropReplicaOperation.coder.json(value)
                    case .createShardingKeyOperation(let value): try Qdrant.CreateShardingKeyOperation.coder.json(value)
                    case .dropShardingKeyOperation(let value): try Qdrant.DropShardingKeyOperation.coder.json(value)
                    case .restartTransferOperation(let value): try Qdrant.RestartTransferOperation.coder.json(value)
                    case .startReshardingOperation(let value): try Qdrant.StartReshardingOperation.coder.json(value)
                    case .abortReshardingOperation(let value): try Qdrant.AbortReshardingOperation.coder.json(value)
                    case .replicatePointsOperation(let value): try Qdrant.ReplicatePointsOperation.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
