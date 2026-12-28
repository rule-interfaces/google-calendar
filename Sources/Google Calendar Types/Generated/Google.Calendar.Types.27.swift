import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConferenceRequest: Hashable, Sendable, JSON.Coded {
        @Named("conferenceSolutionKey")
        public var conferenceSolutionKey: Google.Calendar.ConferenceSolutionKey?
        @Named("requestId")
        public var requestId: String?
        public var status: Google.Calendar.ConferenceRequestStatus?

        public init(conferenceSolutionKey: Google.Calendar.ConferenceSolutionKey? = nil, requestId: String? = nil, status: Google.Calendar.ConferenceRequestStatus? = nil) {
            self.conferenceSolutionKey = conferenceSolutionKey
            self.requestId = requestId
            self.status = status
        }
    }
}
