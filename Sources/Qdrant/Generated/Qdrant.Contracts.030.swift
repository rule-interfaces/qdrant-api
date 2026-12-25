public import HTTP
public import HTTP_Router_Interface
public import Interface

extension QdrantContracts.API.Collections.Points.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matrix: Matrix.Interface, Sendable {
        public protocol Interface {
            var pairs: QdrantContracts.API.Collections.Points.Search.Matrix.Pairs { get }
            var offsets: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets { get }
        }
    }
}

extension QdrantContracts.API.Collections.Points.Search.Matrix: HTTP.Interface {}
