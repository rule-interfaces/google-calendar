public import Coder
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
        maxResults: Int32? = nil,
        minAccessRole: GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery.MinAccessRole? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
        showHidden: Bool? = nil,
        showOwnOrganizationOnly: Bool? = nil,
        syncToken: String? = nil,
        fields: String? = nil,
        address: String? = nil,
        expiration: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        params: [String: String]? = nil,
        payload: Bool? = nil,
        resourceId: String? = nil,
        resourceUri: String? = nil,
        token: String? = nil,
        type: String? = nil
    ) async throws(Google.Calendar.Failure) -> Google.Calendar.Channel {
        try await self.contract.users.me.calendarList.watch.create(
            GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.CreateQuery(
                maxResults: maxResults,
                minAccessRole: minAccessRole,
                pageToken: pageToken,
                showDeleted: showDeleted,
                showHidden: showHidden,
                showOwnOrganizationOnly: showOwnOrganizationOnly,
                syncToken: syncToken,
                fields: fields
            ),
            GoogleCalendarContracts.API.Users.Me.CalendarList.Watch.Request.Create(
                address: address,
                expiration: expiration,
                id: id,
                kind: kind,
                params: params,
                payload: payload,
                resourceId: resourceId,
                resourceUri: resourceUri,
                token: token,
                type: type
            )
        )
    }
}
