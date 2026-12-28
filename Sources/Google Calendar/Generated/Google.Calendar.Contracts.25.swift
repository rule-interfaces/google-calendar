public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me.CalendarList {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me.CalendarList {
    public var watch: Google.Calendar.Path.Users.Me.CalendarList.Watch { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.CalendarList.Watch {
    public func create(
        _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.users.me.calendarList.watch.create(query, request)
    }
}
