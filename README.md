# qdrant-api

An unofficial interface for the Qdrant API. Not affiliated with Qdrant.

Use this package when a program stores and searches vectors in Qdrant.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

The API description `Tests/Fixtures/openapi.json` keeps its vendor's licence, Apache 2.0 (`Tests/Fixtures/LICENSE`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add. It is `docs/redoc/master/openapi.json` of [qdrant/qdrant](https://github.com/qdrant/qdrant/blob/7e46cc0bd3f622c4774ed88905fe42d9b527518c/docs/redoc/master/openapi.json) at commit `7e46cc0`, unchanged, and `Sources/Qdrant/Generated` and `Sources/Qdrant Types/Generated` are generated from it.

## Install

- `.package(url: "https://github.com/rule-interfaces/qdrant-api", branch: "main")`
- `.product(name: "Qdrant", package: "qdrant-api")`
- `.product(name: "Qdrant HTTP Client", package: "qdrant-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Qdrant Test Support", package: "qdrant-api")`

## Products

- `Qdrant` (library)
- `Qdrant HTTP Client` (library)
- `Qdrant Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `Qdrant.API`

- `get()`: `GET /`

### `Qdrant.API.Aliases`

- `get()`: `GET /`

### `Qdrant.API.Cluster`

- `get()`: `GET /`

### `Qdrant.API.Cluster.Peer`

- `delete(peerId:_:)`: `DELETE /`

### `Qdrant.API.Cluster.Recover`

- `create()`: `POST /`

### `Qdrant.API.Cluster.Settings.SharedIndexing`

- `get()`: `GET /`
- `replace(_:_:)`: `PUT /`

### `Qdrant.API.Cluster.Telemetry`

- `get(_:)`: `GET /`

### `Qdrant.API.Collections`

- `get()`: `GET /`
- `get(collectionName:)`: `GET /`
- `replace(collectionName:_:_:)`: `PUT /`
- `update(collectionName:_:_:)`: `PATCH /`
- `delete(collectionName:_:)`: `DELETE /`
- `facet(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Aliases`

- `create(_:_:)`: `POST /`
- `get(collectionName:)`: `GET /`

### `Qdrant.API.Collections.Cluster`

- `get(collectionName:)`: `GET /`
- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Exists`

- `get(collectionName:)`: `GET /`

### `Qdrant.API.Collections.Index`

- `replace(collectionName:_:_:)`: `PUT /`
- `delete(collectionName:fieldName:_:)`: `DELETE /`

### `Qdrant.API.Collections.Optimizations`

- `get(collectionName:_:)`: `GET /`

### `Qdrant.API.Collections.Points`

- `get(collectionName:id:_:)`: `GET /`
- `create(collectionName:_:_:)`: `POST /`
- `replace(collectionName:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Points.Batch`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Count`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Delete`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Payload`

- `create(collectionName:_:_:)`: `POST /`
- `replace(collectionName:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Points.Payload.Clear`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Payload.Delete`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Query`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Query.Batch`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Query.Groups`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Scroll`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Search.Matrix.Offsets`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Search.Matrix.Pairs`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Points.Vectors`

- `replace(collectionName:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Points.Vectors.Delete`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Shards`

- `get(collectionName:)`: `GET /`
- `replace(collectionName:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Shards.Delete`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Shards.Snapshot`

- `get(collectionName:shardId:)`: `GET /`

### `Qdrant.API.Collections.Shards.Snapshots`

- `get(collectionName:shardId:)`
- `create(collectionName:shardId:_:)`: `POST /`
- `get(collectionName:shardId:snapshotName:)`
- `delete(collectionName:shardId:snapshotName:_:)`: `DELETE /`

### `Qdrant.API.Collections.Shards.Snapshots.Recover`

- `replace(collectionName:shardId:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Shards.Snapshots.Upload`

- `create(collectionName:shardId:_:_:)`: `POST /`

### `Qdrant.API.Collections.Snapshots`

- `get(collectionName:)`
- `create(collectionName:_:)`: `POST /`
- `get(collectionName:snapshotName:)`
- `delete(collectionName:snapshotName:_:)`: `DELETE /`

### `Qdrant.API.Collections.Snapshots.Recover`

- `replace(collectionName:_:_:)`: `PUT /`

### `Qdrant.API.Collections.Snapshots.Upload`

- `create(collectionName:_:_:)`: `POST /`

### `Qdrant.API.Collections.Vectors`

- `replace(collectionName:vectorName:_:_:)`: `PUT /`
- `delete(collectionName:vectorName:_:)`: `DELETE /`

### `Qdrant.API.Healthz`

- `get()`: `GET /`

### `Qdrant.API.Issues`

- `get()`: `GET /`
- `delete()`: `DELETE /`

### `Qdrant.API.Livez`

- `get()`: `GET /`

### `Qdrant.API.Metrics`

- `get(_:)`: `GET /`

### `Qdrant.API.Quotas`

- `get()`: `GET /`
- `replace(_:_:)`: `PUT /`

### `Qdrant.API.Readyz`

- `get()`: `GET /`

### `Qdrant.API.Snapshots`

- `get()`: `GET /`
- `create(_:)`: `POST /`
- `get(snapshotName:)`: `GET /`
- `delete(snapshotName:_:)`: `DELETE /`

### `Qdrant.API.Telemetry`

- `get(_:)`: `GET /`

## Laws

- `Qdrant.API.Laws.reads(_:)`
