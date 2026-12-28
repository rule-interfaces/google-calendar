import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceData: Hashable, Sendable, JSON.Coded {
        @Named("conferenceId")
        public var conferenceId: String?
        @Named("conferenceSolution")
        public var conferenceSolution: Google.Calendar.ConferenceSolution?
        @Named("createRequest")
        public var createRequest: Google.Calendar.CreateConferenceRequest?
        @Named("entryPoints")
        public var entryPoints: [Google.Calendar.EntryPoint]?
        public var notes: String?
        public var parameters: Google.Calendar.ConferenceParameters?
        public var signature: String?

        public init(
            conferenceId: String? = nil,
            conferenceSolution: Google.Calendar.ConferenceSolution? = nil,
            createRequest: Google.Calendar.CreateConferenceRequest? = nil,
            entryPoints: [Google.Calendar.EntryPoint]? = nil,
            notes: String? = nil,
            parameters: Google.Calendar.ConferenceParameters? = nil,
            signature: String? = nil
        ) {
            self.conferenceId = conferenceId
            self.conferenceSolution = conferenceSolution
            self.createRequest = createRequest
            self.entryPoints = entryPoints
            self.notes = notes
            self.parameters = parameters
            self.signature = signature
        }
    }
}
