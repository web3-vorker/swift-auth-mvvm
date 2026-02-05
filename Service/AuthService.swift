protocol AuthServiceProtocol {
  func register(_ data: RegisterData) throws -> User
  func login(_ data: LoginData) throws -> User
  func logout()
}

final class AuthService: AuthServiceProtocol {
  // Business logic for authentication and registration.
  private let userStorage: UserStorageProtocol
  private var currentUser: User?

  init(userStorage: UserStorageProtocol) {
    self.userStorage = userStorage
  }

  func register(_ data: RegisterData) throws -> User {
    if userStorage.fetchUser(email: data.email) != nil {
      throw AuthErrors.userAlreadyExists
    }

    let newUser = User(
      name: data.name,
      email: data.email,
      password: data.password
    )

    userStorage.saveUser(newUser)
    currentUser = newUser
    return newUser
  }

  func login(_ data: LoginData) throws -> User {
    guard let storedUser = userStorage.fetchUser(email: data.email) else {
      throw AuthErrors.userNotFound
    }

    if storedUser.password == data.password {
      currentUser = storedUser
      return storedUser
    } else {
      throw AuthErrors.invalidCredentials
    }
  }

  func logout() {
    currentUser = nil
  }
}
