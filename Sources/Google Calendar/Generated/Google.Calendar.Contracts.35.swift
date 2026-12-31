public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar {
    public struct Acl: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar {
    public var acl: Google.Calendar.Path.Calendar.Acl { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Acl {
    public func list(
        maxResults: Int32? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
        syncToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Acl {
        try await self.contract.calendars.acl.list(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Acl.Request.ListQuery(maxResults: maxResults, pageToken: pageToken, showDeleted: showDeleted, syncToken: syncToken, fields: fields)
        )
    }

    public func create(
        sendNotifications: Bool? = nil,
        fields: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        role: String? = nil,
        scope: GoogleCalendarContracts.API.Calendars.Acl.Request.Create.Scope? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.AclRule {
        try await self.contract.calendars.acl.create(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Acl.Request.CreateQuery(sendNotifications: sendNotifications, fields: fields),
            GoogleCalendarContracts.API.Calendars.Acl.Request.Create(etag: etag, id: id, kind: kind, role: role, scope: scope)
        )
    }
}
