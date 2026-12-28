import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventLabel: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: String?
        public var id: String?
        public var name: String?

        public init(backgroundColor: String? = nil, id: String? = nil, name: String? = nil) {
            self.backgroundColor = backgroundColor
            self.id = id
            self.name = name
        }
    }
}
