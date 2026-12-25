#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Qdrant
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("QdrantContracts.API.Collections.Shards.Delete.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Delete.Create.route) }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshot.Get.route", expected: 4) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshot.Get.route) }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.Upload.Create.route", expected: 4) {
                Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.Upload.Create.route)
            }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.Recover.Replace.route", expected: 4) {
                Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.Recover.Replace.route)
            }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardId.route", expected: 4) {
                Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardId.route)
            }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.Create.route", expected: 4) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.Create.route) }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardIdSnapshotName.route", expected: 4) {
                Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.GetCollectionNameShardIdSnapshotName.route)
            }
            Self.record("QdrantContracts.API.Collections.Shards.Snapshots.Delete.route", expected: 4) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Snapshots.Delete.route) }
            Self.record("QdrantContracts.API.Collections.Shards.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Get.route) }
            Self.record("QdrantContracts.API.Collections.Shards.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Shards.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Aliases.Create.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.Aliases.Create.route) }
            Self.record("QdrantContracts.API.Collections.Aliases.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Aliases.Get.route) }
            Self.record("QdrantContracts.API.Collections.Index.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Index.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Index.Delete.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Index.Delete.route) }
            Self.record("QdrantContracts.API.Collections.Exists.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Exists.Get.route) }
            Self.record("QdrantContracts.API.Collections.Vectors.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Vectors.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Vectors.Delete.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Vectors.Delete.route) }
            Self.record("QdrantContracts.API.Collections.Cluster.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Cluster.Get.route) }
            Self.record("QdrantContracts.API.Collections.Cluster.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Cluster.Create.route) }
            Self.record("QdrantContracts.API.Collections.Optimizations.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Optimizations.Get.route) }
            Self.record("QdrantContracts.API.Collections.Snapshots.Upload.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Snapshots.Upload.Create.route) }
            Self.record("QdrantContracts.API.Collections.Snapshots.Recover.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Snapshots.Recover.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Snapshots.GetCollectionName.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Snapshots.GetCollectionName.route) }
            Self.record("QdrantContracts.API.Collections.Snapshots.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Snapshots.Create.route) }
            Self.record("QdrantContracts.API.Collections.Snapshots.GetCollectionNameSnapshotName.route", expected: 3) {
                Benchmark.consume(QdrantContracts.API.Collections.Snapshots.GetCollectionNameSnapshotName.route)
            }
            Self.record("QdrantContracts.API.Collections.Snapshots.Delete.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Snapshots.Delete.route) }
            Self.record("QdrantContracts.API.Collections.Points.Delete.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Delete.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Vectors.Delete.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Vectors.Delete.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Vectors.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Vectors.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Points.Payload.Delete.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Payload.Delete.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Payload.Clear.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Payload.Clear.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Payload.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Payload.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Payload.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Payload.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Points.Batch.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Batch.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Scroll.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Scroll.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Count.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Count.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Query.Batch.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Query.Batch.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Query.Groups.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Query.Groups.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Query.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Query.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Create.route", expected: 3) {
                Benchmark.consume(QdrantContracts.API.Collections.Points.Search.Matrix.Pairs.Create.route)
            }
            Self.record("QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Create.route", expected: 3) {
                Benchmark.consume(QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Create.route)
            }
            Self.record("QdrantContracts.API.Collections.Points.Get.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Get.route) }
            Self.record("QdrantContracts.API.Collections.Points.Create.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Create.route) }
            Self.record("QdrantContracts.API.Collections.Points.Replace.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Points.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.Get.route) }
            Self.record("QdrantContracts.API.Collections.GetCollectionName.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.GetCollectionName.route) }
            Self.record("QdrantContracts.API.Collections.Replace.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.Replace.route) }
            Self.record("QdrantContracts.API.Collections.Update.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.Update.route) }
            Self.record("QdrantContracts.API.Collections.Delete.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Collections.Delete.route) }
            Self.record("QdrantContracts.API.Collections.Facet.route", expected: 3) { Benchmark.consume(QdrantContracts.API.Collections.Facet.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("QdrantContracts.API.Telemetry.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Telemetry.Get.route) }
            Self.record("QdrantContracts.API.Metrics.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Metrics.Get.route) }
            Self.record("QdrantContracts.API.Healthz.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Healthz.Get.route) }
            Self.record("QdrantContracts.API.Livez.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Livez.Get.route) }
            Self.record("QdrantContracts.API.Readyz.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Readyz.Get.route) }
            Self.record("QdrantContracts.API.Issues.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Issues.Get.route) }
            Self.record("QdrantContracts.API.Issues.Delete.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Issues.Delete.route) }
            Self.record("QdrantContracts.API.Cluster.Telemetry.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Telemetry.Get.route) }
            Self.record("QdrantContracts.API.Cluster.Settings.SharedIndexing.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Settings.SharedIndexing.Get.route) }
            Self.record("QdrantContracts.API.Cluster.Settings.SharedIndexing.Replace.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Settings.SharedIndexing.Replace.route) }
            Self.record("QdrantContracts.API.Cluster.Recover.Create.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Recover.Create.route) }
            Self.record("QdrantContracts.API.Cluster.Peer.Delete.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Peer.Delete.route) }
            Self.record("QdrantContracts.API.Cluster.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Cluster.Get.route) }
            Self.record("QdrantContracts.API.Quotas.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Quotas.Get.route) }
            Self.record("QdrantContracts.API.Quotas.Replace.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Quotas.Replace.route) }
            Self.record("QdrantContracts.API.Aliases.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Aliases.Get.route) }
            Self.record("QdrantContracts.API.Snapshots.Get.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Snapshots.Get.route) }
            Self.record("QdrantContracts.API.Snapshots.Create.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Snapshots.Create.route) }
            Self.record("QdrantContracts.API.Snapshots.GetSnapshotName.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Snapshots.GetSnapshotName.route) }
            Self.record("QdrantContracts.API.Snapshots.Delete.route", expected: 2) { Benchmark.consume(QdrantContracts.API.Snapshots.Delete.route) }
            Self.record("QdrantContracts.API.Get.route", expected: 1) { Benchmark.consume(QdrantContracts.API.Get.route) }
        }
    }
#endif
