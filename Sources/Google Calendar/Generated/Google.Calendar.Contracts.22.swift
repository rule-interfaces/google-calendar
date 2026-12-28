public import Google_Calendar_Types

extension Google.Calendar.Path {
    public struct Users: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path {
    public var users: Google.Calendar.Path.Users { .init(contract: contract) }
}
