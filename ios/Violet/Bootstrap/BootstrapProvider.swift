import Foundation
enum BootstrapState: Equatable { case unavailable, notConfigured, installed(version: String), failed(reason: String) }
/// Future verified Procursus backend. This scaffold contains no installer or filesystem modification.
protocol BootstrapProvider { func currentState() async -> BootstrapState }
struct PlaceholderProcursusProvider: BootstrapProvider { func currentState() async -> BootstrapState { .notConfigured } }