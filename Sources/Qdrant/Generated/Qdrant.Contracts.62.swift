public import Byte

extension Qdrant.Path {
    public struct Collection: Sendable {
        let contract: Qdrant.API
        let collectionName: String
        public var shards: Qdrant.Path.Collection.Shards { .init(contract: contract, collectionName: collectionName) }
        public var aliases: Qdrant.Path.Collection.Aliases { .init(contract: contract, collectionName: collectionName) }
        public var index: Qdrant.Path.Collection.Index { .init(contract: contract, collectionName: collectionName) }
        public var exists: Qdrant.Path.Collection.Exists { .init(contract: contract, collectionName: collectionName) }
        public var vectors: Qdrant.Path.Collection.Vectors { .init(contract: contract, collectionName: collectionName) }
        public var cluster: Qdrant.Path.Collection.Cluster { .init(contract: contract, collectionName: collectionName) }
        public var optimizations: Qdrant.Path.Collection.Optimizations { .init(contract: contract, collectionName: collectionName) }
        public var snapshots: Qdrant.Path.Collection.Snapshots { .init(contract: contract, collectionName: collectionName) }
        public var points: Qdrant.Path.Collection.Points { .init(contract: contract, collectionName: collectionName) }
        public func shard(_ shardId: Int64) -> Qdrant.Path.Collection.Shard { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
        public func field(_ fieldName: String) -> Qdrant.Path.Collection.Field { .init(contract: contract, collectionName: collectionName, fieldName: fieldName) }
        public func vector(_ vectorName: String) -> Qdrant.Path.Collection.Vector { .init(contract: contract, collectionName: collectionName, vectorName: vectorName) }
        public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Snapshot { .init(contract: contract, collectionName: collectionName, snapshotName: snapshotName) }
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.GetCollectionName { try await self.contract.collections.get(collectionName: self.collectionName) }
        public func replace(
            _ query: Qdrant.API.Collections.Request.ReplaceQuery,
            _ request: Qdrant.API.Collections.Request.Replace
        ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Replace { try await self.contract.collections.replace(collectionName: self.collectionName, query, request) }
        public func update(_ query: Qdrant.API.Collections.Request.UpdateQuery, _ request: Qdrant.API.Collections.Request.Update) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Update {
            try await self.contract.collections.update(collectionName: self.collectionName, query, request)
        }
        public func delete(timeout: Int64? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Delete {
            try await self.contract.collections.delete(collectionName: self.collectionName, Qdrant.API.Collections.Request.DeleteQuery(timeout: timeout))
        }
        public func facet(_ query: Qdrant.API.Collections.Request.FacetQuery, _ request: Qdrant.API.Collections.Request.Facet) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Reply.Facet {
            try await self.contract.collections.facet(collectionName: self.collectionName, query, request)
        }

        public struct Shards: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public var delete: Qdrant.Path.Collection.Shards.Delete { .init(contract: contract, collectionName: collectionName) }
            public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Reply.Get { try await self.contract.collections.shards.get(collectionName: self.collectionName) }
            public func replace(
                _ query: Qdrant.API.Collections.Shards.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Shards.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Reply.Replace { try await self.contract.collections.shards.replace(collectionName: self.collectionName, query, request) }

            public struct Delete: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Shards.Delete.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Shards.Delete.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Delete.Reply.Create {
                    try await self.contract.collections.shards.delete.create(collectionName: self.collectionName, query, request)
                }
            }
        }

        public struct Aliases: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Aliases.Reply.Get { try await self.contract.collections.aliases.get(collectionName: self.collectionName) }
        }

        public struct Index: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public func replace(
                _ query: Qdrant.API.Collections.Index.Request.ReplaceQuery,
                _ request: Qdrant.API.Collections.Index.Request.Replace
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Index.Reply.Replace { try await self.contract.collections.index.replace(collectionName: self.collectionName, query, request) }
        }

        public struct Exists: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Exists.Reply.Get { try await self.contract.collections.exists.get(collectionName: self.collectionName) }
        }

        public struct Vectors: Sendable {
            let contract: Qdrant.API
            let collectionName: String
        }

        public struct Cluster: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Cluster.Reply.Get { try await self.contract.collections.cluster.get(collectionName: self.collectionName) }
            public func create(
                _ query: Qdrant.API.Collections.Cluster.Request.CreateQuery,
                _ request: Qdrant.ClusterOperations
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Cluster.Reply.Create { try await self.contract.collections.cluster.create(collectionName: self.collectionName, query, request) }
        }

        public struct Optimizations: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public func get(with: String? = nil, completedLimit: Int64? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Optimizations.Reply.Get {
                try await self.contract.collections.optimizations.get(
                    collectionName: self.collectionName,
                    Qdrant.API.Collections.Optimizations.Request.GetQuery(with: with, completedLimit: completedLimit)
                )
            }
        }

        public struct Snapshots: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public var upload: Qdrant.Path.Collection.Snapshots.Upload { .init(contract: contract, collectionName: collectionName) }
            public var recover: Qdrant.Path.Collection.Snapshots.Recover { .init(contract: contract, collectionName: collectionName) }
            public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.GetCollectionName {
                try await self.contract.collections.snapshots.get(collectionName: self.collectionName)
            }
            public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.Create {
                try await self.contract.collections.snapshots.create(collectionName: self.collectionName, Qdrant.API.Collections.Snapshots.Request.CreateQuery(wait: wait))
            }

            public struct Upload: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Snapshots.Upload.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Snapshots.Upload.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Upload.Reply.Create {
                    try await self.contract.collections.snapshots.upload.create(collectionName: self.collectionName, query, request)
                }
            }

            public struct Recover: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func replace(
                    _ query: Qdrant.API.Collections.Snapshots.Recover.Request.ReplaceQuery,
                    _ request: Qdrant.API.Collections.Snapshots.Recover.Request.Replace
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Recover.Reply.Replace {
                    try await self.contract.collections.snapshots.recover.replace(collectionName: self.collectionName, query, request)
                }
            }
        }

        public struct Points: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            public var delete: Qdrant.Path.Collection.Points.Delete { .init(contract: contract, collectionName: collectionName) }
            public var vectors: Qdrant.Path.Collection.Points.Vectors { .init(contract: contract, collectionName: collectionName) }
            public var payload: Qdrant.Path.Collection.Points.Payload { .init(contract: contract, collectionName: collectionName) }
            public var batch: Qdrant.Path.Collection.Points.Batch { .init(contract: contract, collectionName: collectionName) }
            public var scroll: Qdrant.Path.Collection.Points.Scroll { .init(contract: contract, collectionName: collectionName) }
            public var count: Qdrant.Path.Collection.Points.Count { .init(contract: contract, collectionName: collectionName) }
            public var query: Qdrant.Path.Collection.Points.Query { .init(contract: contract, collectionName: collectionName) }
            public var search: Qdrant.Path.Collection.Points.Search { .init(contract: contract, collectionName: collectionName) }
            public func callAsFunction(_ id: String) -> Qdrant.Path.Collection.Points.Item { .init(contract: contract, collectionName: collectionName, id: id) }
            public func create(
                _ query: Qdrant.API.Collections.Points.Request.CreateQuery,
                _ request: Qdrant.API.Collections.Points.Request.Create
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Reply.Create { try await self.contract.collections.points.create(collectionName: self.collectionName, query, request) }
            public func replace(
                _ query: Qdrant.API.Collections.Points.Request.ReplaceQuery,
                _ request: Qdrant.PointInsertOperations
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Reply.Replace { try await self.contract.collections.points.replace(collectionName: self.collectionName, query, request) }

            public struct Delete: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Points.Delete.Request.CreateQuery,
                    _ request: Qdrant.PointsSelector
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Delete.Reply.Create {
                    try await self.contract.collections.points.delete.create(collectionName: self.collectionName, query, request)
                }
            }

            public struct Vectors: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public var delete: Qdrant.Path.Collection.Points.Vectors.Delete { .init(contract: contract, collectionName: collectionName) }
                public func replace(
                    _ query: Qdrant.API.Collections.Points.Vectors.Request.ReplaceQuery,
                    _ request: Qdrant.API.Collections.Points.Vectors.Request.Replace
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Vectors.Reply.Replace {
                    try await self.contract.collections.points.vectors.replace(collectionName: self.collectionName, query, request)
                }

                public struct Delete: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public func create(
                        _ query: Qdrant.API.Collections.Points.Vectors.Delete.Request.CreateQuery,
                        _ request: Qdrant.API.Collections.Points.Vectors.Delete.Request.Create
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Vectors.Delete.Reply.Create {
                        try await self.contract.collections.points.vectors.delete.create(collectionName: self.collectionName, query, request)
                    }
                }
            }

            public struct Payload: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public var delete: Qdrant.Path.Collection.Points.Payload.Delete { .init(contract: contract, collectionName: collectionName) }
                public var clear: Qdrant.Path.Collection.Points.Payload.Clear { .init(contract: contract, collectionName: collectionName) }
                public func create(
                    _ query: Qdrant.API.Collections.Points.Payload.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Points.Payload.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Payload.Reply.Create {
                    try await self.contract.collections.points.payload.create(collectionName: self.collectionName, query, request)
                }
                public func replace(
                    _ query: Qdrant.API.Collections.Points.Payload.Request.ReplaceQuery,
                    _ request: Qdrant.API.Collections.Points.Payload.Request.Replace
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Payload.Reply.Replace {
                    try await self.contract.collections.points.payload.replace(collectionName: self.collectionName, query, request)
                }

                public struct Delete: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public func create(
                        _ query: Qdrant.API.Collections.Points.Payload.Delete.Request.CreateQuery,
                        _ request: Qdrant.API.Collections.Points.Payload.Delete.Request.Create
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Payload.Delete.Reply.Create {
                        try await self.contract.collections.points.payload.delete.create(collectionName: self.collectionName, query, request)
                    }
                }

                public struct Clear: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public func create(
                        _ query: Qdrant.API.Collections.Points.Payload.Clear.Request.CreateQuery,
                        _ request: Qdrant.PointsSelector
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Payload.Clear.Reply.Create {
                        try await self.contract.collections.points.payload.clear.create(collectionName: self.collectionName, query, request)
                    }
                }
            }

            public struct Batch: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Points.Batch.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Points.Batch.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Batch.Reply.Create {
                    try await self.contract.collections.points.batch.create(collectionName: self.collectionName, query, request)
                }
            }

            public struct Scroll: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Points.Scroll.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Points.Scroll.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Scroll.Reply.Create {
                    try await self.contract.collections.points.scroll.create(collectionName: self.collectionName, query, request)
                }
            }

            public struct Count: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public func create(
                    _ query: Qdrant.API.Collections.Points.Count.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Points.Count.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Count.Reply.Create {
                    try await self.contract.collections.points.count.create(collectionName: self.collectionName, query, request)
                }
            }

            public struct Query: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public var batch: Qdrant.Path.Collection.Points.Query.Batch { .init(contract: contract, collectionName: collectionName) }
                public var groups: Qdrant.Path.Collection.Points.Query.Groups { .init(contract: contract, collectionName: collectionName) }
                public func create(
                    _ query: Qdrant.API.Collections.Points.Query.Request.CreateQuery,
                    _ request: Qdrant.API.Collections.Points.Query.Request.Create
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Query.Reply.Create {
                    try await self.contract.collections.points.query.create(collectionName: self.collectionName, query, request)
                }

                public struct Batch: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public func create(
                        _ query: Qdrant.API.Collections.Points.Query.Batch.Request.CreateQuery,
                        _ request: Qdrant.API.Collections.Points.Query.Batch.Request.Create
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Query.Batch.Reply.Create {
                        try await self.contract.collections.points.query.batch.create(collectionName: self.collectionName, query, request)
                    }
                }

                public struct Groups: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public func create(
                        _ query: Qdrant.API.Collections.Points.Query.Groups.Request.CreateQuery,
                        _ request: Qdrant.API.Collections.Points.Query.Groups.Request.Create
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Query.Groups.Reply.Create {
                        try await self.contract.collections.points.query.groups.create(collectionName: self.collectionName, query, request)
                    }
                }
            }

            public struct Search: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                public var matrix: Qdrant.Path.Collection.Points.Search.Matrix { .init(contract: contract, collectionName: collectionName) }

                public struct Matrix: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    public var pairs: Qdrant.Path.Collection.Points.Search.Matrix.Pairs { .init(contract: contract, collectionName: collectionName) }
                    public var offsets: Qdrant.Path.Collection.Points.Search.Matrix.Offsets { .init(contract: contract, collectionName: collectionName) }

                    public struct Pairs: Sendable {
                        let contract: Qdrant.API
                        let collectionName: String
                        public func create(
                            _ query: Qdrant.API.Collections.Points.Search.Matrix.Pairs.Request.CreateQuery,
                            _ request: Qdrant.API.Collections.Points.Search.Matrix.Pairs.Request.Create
                        ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Search.Matrix.Pairs.Reply.Create {
                            try await self.contract.collections.points.search.matrix.pairs.create(collectionName: self.collectionName, query, request)
                        }
                    }

                    public struct Offsets: Sendable {
                        let contract: Qdrant.API
                        let collectionName: String
                        public func create(
                            _ query: Qdrant.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery,
                            _ request: Qdrant.API.Collections.Points.Search.Matrix.Offsets.Request.Create
                        ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Search.Matrix.Offsets.Reply.Create {
                            try await self.contract.collections.points.search.matrix.offsets.create(collectionName: self.collectionName, query, request)
                        }
                    }
                }
            }

            public struct Item: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                let id: String
                public func get(
                    consistency: Qdrant.API.Collections.Points.Request.GetQuery.Consistency? = nil,
                    timeout: Int64? = nil
                ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Points.Reply.Get {
                    try await self.contract.collections.points.get(
                        collectionName: self.collectionName,
                        id: self.id,
                        Qdrant.API.Collections.Points.Request.GetQuery(consistency: consistency, timeout: timeout)
                    )
                }
            }
        }

        public struct Shard: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            let shardId: Int64
            public var snapshot: Qdrant.Path.Collection.Shard.Snapshot { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
            public var snapshots: Qdrant.Path.Collection.Shard.Snapshots { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
            public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Shard.SnapshotStep {
                .init(contract: contract, collectionName: collectionName, shardId: shardId, snapshotName: snapshotName)
            }

            public struct Snapshot: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                let shardId: Int64
                public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.collections.shards.snapshot.get(collectionName: self.collectionName, shardId: self.shardId) }
            }

            public struct Snapshots: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                let shardId: Int64
                public var upload: Qdrant.Path.Collection.Shard.Snapshots.Upload { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
                public var recover: Qdrant.Path.Collection.Shard.Snapshots.Recover { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
                public func get() async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId {
                    try await self.contract.collections.shards.snapshots.get(collectionName: self.collectionName, shardId: self.shardId)
                }
                public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Reply.Create {
                    try await self.contract.collections.shards.snapshots.create(
                        collectionName: self.collectionName,
                        shardId: self.shardId,
                        Qdrant.API.Collections.Shards.Snapshots.Request.CreateQuery(wait: wait)
                    )
                }

                public struct Upload: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    let shardId: Int64
                    public func create(
                        _ query: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery,
                        _ request: Qdrant.API.Collections.Shards.Snapshots.Upload.Request.Create
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Upload.Reply.Create {
                        try await self.contract.collections.shards.snapshots.upload.create(collectionName: self.collectionName, shardId: self.shardId, query, request)
                    }
                }

                public struct Recover: Sendable {
                    let contract: Qdrant.API
                    let collectionName: String
                    let shardId: Int64
                    public func replace(
                        _ query: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery,
                        _ request: Qdrant.API.Collections.Shards.Snapshots.Recover.Request.Replace
                    ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Recover.Reply.Replace {
                        try await self.contract.collections.shards.snapshots.recover.replace(collectionName: self.collectionName, shardId: self.shardId, query, request)
                    }
                }
            }

            public struct SnapshotStep: Sendable {
                let contract: Qdrant.API
                let collectionName: String
                let shardId: Int64
                let snapshotName: String
                public func get() async throws(Qdrant.Failure) -> [Byte] {
                    try await self.contract.collections.shards.snapshots.get(collectionName: self.collectionName, shardId: self.shardId, snapshotName: self.snapshotName)
                }
                public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Shards.Snapshots.Reply.Delete {
                    try await self.contract.collections.shards.snapshots.delete(
                        collectionName: self.collectionName,
                        shardId: self.shardId,
                        snapshotName: self.snapshotName,
                        Qdrant.API.Collections.Shards.Snapshots.Request.DeleteQuery(wait: wait)
                    )
                }
            }
        }

        public struct Field: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            let fieldName: String
            public func delete(
                wait: Bool? = nil,
                ordering: Qdrant.API.Collections.Index.Request.DeleteQuery.Ordering? = nil,
                timeout: Int64? = nil
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Index.Reply.Delete {
                try await self.contract.collections.index.delete(
                    collectionName: self.collectionName,
                    fieldName: self.fieldName,
                    Qdrant.API.Collections.Index.Request.DeleteQuery(wait: wait, ordering: ordering, timeout: timeout)
                )
            }
        }

        public struct Vector: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            let vectorName: String
            public func replace(
                _ query: Qdrant.API.Collections.Vectors.Request.ReplaceQuery,
                _ request: Qdrant.VectorNameConfig
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Vectors.Reply.Replace {
                try await self.contract.collections.vectors.replace(collectionName: self.collectionName, vectorName: self.vectorName, query, request)
            }
            public func delete(
                wait: Bool? = nil,
                ordering: Qdrant.API.Collections.Vectors.Request.DeleteQuery.Ordering? = nil,
                timeout: Int64? = nil
            ) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Vectors.Reply.Delete {
                try await self.contract.collections.vectors.delete(
                    collectionName: self.collectionName,
                    vectorName: self.vectorName,
                    Qdrant.API.Collections.Vectors.Request.DeleteQuery(wait: wait, ordering: ordering, timeout: timeout)
                )
            }
        }

        public struct Snapshot: Sendable {
            let contract: Qdrant.API
            let collectionName: String
            let snapshotName: String
            public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.collections.snapshots.get(collectionName: self.collectionName, snapshotName: self.snapshotName) }
            public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Collections.Snapshots.Reply.Delete {
                try await self.contract.collections.snapshots.delete(
                    collectionName: self.collectionName,
                    snapshotName: self.snapshotName,
                    Qdrant.API.Collections.Snapshots.Request.DeleteQuery(wait: wait)
                )
            }
        }
    }
}
