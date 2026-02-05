protocol UserStorageProtocol {
  func saveUser(_ user: User)
  func fetchUser(_ email: String) -> User?
}

final class UserStorage: UserStorageProtocol {
  // In-memory storage for users.
  private var users: [String: User] = [:]

  func saveUser(_ user: User) {
    users[user.email] = user
  }

  func fetchUser(_ email: String) -> User? {
    return users[email]
  }
}
