public import Google_Calendar

extension Google.Calendar.API.Users.Me.CalendarList.Watch {
    public enum Laws {}
}

extension Google.Calendar.API.Users.Me.CalendarList.Watch.Laws {
    public static func reads(_ call: Google.Calendar.API.Users.Me.CalendarList.Watch.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Users.Me.CalendarList.Watch.router)
    }
}
