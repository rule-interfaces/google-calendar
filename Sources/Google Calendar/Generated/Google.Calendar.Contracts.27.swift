public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me.Settings {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me.Settings {
    public var watch: Google.Calendar.Path.Users.Me.Settings.Watch { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.Settings.Watch {
    public func create(
        _ query: GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Users.Me.Settings.Watch.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.users.me.settings.watch.create(query, request)
    }
}
