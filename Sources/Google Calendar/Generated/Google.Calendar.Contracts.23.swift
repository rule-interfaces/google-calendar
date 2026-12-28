public import Google_Calendar_Types

extension Google.Calendar.Path.Users {
    public struct Me: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users {
    public var me: Google.Calendar.Path.Users.Me { .init(contract: contract) }
}
