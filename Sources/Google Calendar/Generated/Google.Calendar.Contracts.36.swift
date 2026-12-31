public import Coder
public import Google_Calendar_Types

extension Google.Calendar.Path.Calendar.Acl {
    public struct Watch: Sendable {
        package let contract: GoogleCalendarContracts.API
        package let calendarId: String
    }
}

extension Google.Calendar.Path.Calendar.Acl {
    public var watch: Google.Calendar.Path.Calendar.Acl.Watch { .init(contract: contract, calendarId: calendarId) }
}

extension Google.Calendar.Path.Calendar.Acl.Watch {
    public func create(
        maxResults: Int32? = nil,
        pageToken: String? = nil,
        showDeleted: Bool? = nil,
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
        try await self.contract.calendars.acl.watch.create(
            calendarId: self.calendarId,
            GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.CreateQuery(maxResults: maxResults, pageToken: pageToken, showDeleted: showDeleted, syncToken: syncToken, fields: fields),
            GoogleCalendarContracts.API.Calendars.Acl.Watch.Request.Create(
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
