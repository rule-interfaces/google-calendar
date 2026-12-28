import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceSolution: Hashable, Sendable, JSON.Coded {
        @Named("iconUri")
        public var iconUri: String?
        public var key: Google.Calendar.ConferenceSolutionKey?
        public var name: String?

        public init(iconUri: String? = nil, key: Google.Calendar.ConferenceSolutionKey? = nil, name: String? = nil) {
            self.iconUri = iconUri
            self.key = key
            self.name = name
        }
    }
}
