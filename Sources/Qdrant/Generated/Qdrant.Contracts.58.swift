extension Qdrant.Path {
    public struct Cluster: Sendable {
        let contract: Qdrant.API
        public var telemetry: Qdrant.Path.Cluster.Telemetry { .init(contract: contract) }
        public var settings: Qdrant.Path.Cluster.Settings { .init(contract: contract) }
        public var recover: Qdrant.Path.Cluster.Recover { .init(contract: contract) }
        public var peer: Qdrant.Path.Cluster.Peer { .init(contract: contract) }
        public func peer(_ peerId: Int64) -> Qdrant.Path.Cluster.PeerStep { .init(contract: contract, peerId: peerId) }
        public func get() async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Reply.Get { try await self.contract.cluster.get() }

        public struct Telemetry: Sendable {
            let contract: Qdrant.API
            public func get(detailsLevel: Int64? = nil, timeout: Int64? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Telemetry.Reply.Get {
                try await self.contract.cluster.telemetry.get(Qdrant.API.Cluster.Telemetry.Request.GetQuery(detailsLevel: detailsLevel, timeout: timeout))
            }
        }

        public struct Settings: Sendable {
            let contract: Qdrant.API
            public var sharedIndexing: Qdrant.Path.Cluster.Settings.SharedIndexing { .init(contract: contract) }

            public struct SharedIndexing: Sendable {
                let contract: Qdrant.API
                public func get() async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Settings.SharedIndexing.Reply.Get { try await self.contract.cluster.settings.sharedIndexing.get() }
                public func replace(
                    _ query: Qdrant.API.Cluster.Settings.SharedIndexing.Request.ReplaceQuery,
                    _ request: Qdrant.API.Cluster.Settings.SharedIndexing.Request.Replace
                ) async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Settings.SharedIndexing.Reply.Replace { try await self.contract.cluster.settings.sharedIndexing.replace(query, request) }
            }
        }

        public struct Recover: Sendable {
            let contract: Qdrant.API
            public func create() async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Recover.Reply.Create { try await self.contract.cluster.recover.create() }
        }

        public struct Peer: Sendable {
            let contract: Qdrant.API
        }

        public struct PeerStep: Sendable {
            let contract: Qdrant.API
            let peerId: Int64
            public func delete(timeout: Int64? = nil, force: Bool? = nil) async throws(Qdrant.Failure) -> Qdrant.API.Cluster.Peer.Reply.Delete {
                try await self.contract.cluster.peer.delete(peerId: self.peerId, Qdrant.API.Cluster.Peer.Request.DeleteQuery(timeout: timeout, force: force))
            }
        }
    }
}
