public import Google_Calendar

extension Google.Calendar.API.Users {
    public enum Laws {}
}

extension Google.Calendar.API.Users.Laws {
    public static func reads(_ call: Google.Calendar.API.Users.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Calendar.API.Users.router)
    }
}
