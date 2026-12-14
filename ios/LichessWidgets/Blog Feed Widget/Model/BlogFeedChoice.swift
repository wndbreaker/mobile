import Foundation

enum BlogFeedChoice: String {
    case officialBlog
    case communityBlog
    case userBlog

    func feedURL(username: String?) -> String? {
        switch self {
        case .officialBlog: return "https://chess.sawyerlikescode.com/@/Lichess/blog.atom"
        case .communityBlog: return "https://chess.sawyerlikescode.com/blog/community.atom"
        case .userBlog:
            guard let username, !username.isEmpty else { return nil }
            return "https://chess.sawyerlikescode.com/@/\(username)/blog.atom"
        }
    }
}
