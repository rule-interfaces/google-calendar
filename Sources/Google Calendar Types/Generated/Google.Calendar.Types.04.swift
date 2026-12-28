import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Calendar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventAttachment: Hashable, Sendable, JSON.Coded {
        @Named("fileId")
        public var fileId: String?
        @Named("fileUrl")
        public var fileUrl: String?
        @Named("iconLink")
        public var iconLink: String?
        @Named("mimeType")
        public var mimeType: String?
        public var title: String?

        public init(fileId: String? = nil, fileUrl: String? = nil, iconLink: String? = nil, mimeType: String? = nil, title: String? = nil) {
            self.fileId = fileId
            self.fileUrl = fileUrl
            self.iconLink = iconLink
            self.mimeType = mimeType
            self.title = title
        }
    }
}
