import Foundation

struct UserModel {
    var username: String
    var userID: String

    var isValid: Bool {
        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !userID.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
