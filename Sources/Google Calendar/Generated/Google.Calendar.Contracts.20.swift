public import Google_Calendar_Types

extension Google.Calendar {
    public struct Path: Sendable {
        package let contract: GoogleCalendarContracts.API

        public init(_ api: GoogleCalendarContracts.API) { contract = api }
    }
}
