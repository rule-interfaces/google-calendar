public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColorDefinition: Hashable, Sendable, JSON.Coded {
        public var background: String?
        public var foreground: String?

        public init(background: String? = nil, foreground: String? = nil) {
            self.background = background
            self.foreground = foreground
        }
    }
}
