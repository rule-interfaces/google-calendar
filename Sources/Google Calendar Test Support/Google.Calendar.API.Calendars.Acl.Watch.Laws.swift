public import Google_Calendar

extension Google.Calendar.API.Calendars.Acl.Watch {
    public enum Laws {}
}

extension Google.Calendar.API.Calendars.Acl.Watch.Laws {
    public static func reads(_ call: Google.Calendar.API.Calendars.Acl.Watch.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Calendars.Acl.Watch.router)
    }
}
