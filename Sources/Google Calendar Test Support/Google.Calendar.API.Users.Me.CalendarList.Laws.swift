public import Google_Calendar

extension Google.Calendar.API.Users.Me.CalendarList {
    public enum Laws {}
}

extension Google.Calendar.API.Users.Me.CalendarList.Laws {
    public static func reads(_ call: Google.Calendar.API.Users.Me.CalendarList.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Users.Me.CalendarList.router)
    }
}
