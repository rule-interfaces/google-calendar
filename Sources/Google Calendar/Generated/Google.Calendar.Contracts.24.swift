public import Google_Calendar_Types

extension Google.Calendar.Path.Users.Me {
    public struct CalendarList: Sendable {
        package let contract: GoogleCalendarContracts.API
    }
}

extension Google.Calendar.Path.Users.Me {
    public var calendarList: Google.Calendar.Path.Users.Me.CalendarList { .init(contract: contract) }
}

extension Google.Calendar.Path.Users.Me.CalendarList {
    public func list(
        maxResults: Int32? = nil,
        minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery.MinAccessRole? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
        showHidden: Bool? = nil,
        showOwnOrganizationOnly: Bool? = nil,
        syncToken: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarList {
        try await self.contract.users.me.calendarList.list(
            GoogleCalendarContracts.API.Users.Me.CalendarList.Request.ListQuery(
                maxResults: maxResults,
                minAccessRole: minAccessRole,
                pageToken: pageToken,
                showDeleted: showDeleted,
                showHidden: showHidden,
                showOwnOrganizationOnly: showOwnOrganizationOnly,
                syncToken: syncToken
            )
        )
    }

    public func create(
        _ query: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.CreateQuery,
        _ request: GoogleCalendarContracts.API.Users.Me.CalendarList.Request.Create
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.CalendarListEntry {
        try await self.contract.users.me.calendarList.create(query, request)
    }
}
