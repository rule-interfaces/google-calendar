import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventFocusTimeProperties: Hashable, Sendable, JSON.Coded {
        @Named("autoDeclineMode")
        public var autoDeclineMode: String?
        @Named("chatStatus")
        public var chatStatus: String?
        @Named("declineMessage")
        public var declineMessage: String?

        public init(autoDeclineMode: String? = nil, chatStatus: String? = nil, declineMessage: String? = nil) {
            self.autoDeclineMode = autoDeclineMode
            self.chatStatus = chatStatus
            self.declineMessage = declineMessage
        }
    }
}
