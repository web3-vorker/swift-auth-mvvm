final class AuthViewModel {
  // Coordinates user actions and updates auth state.
  private(set) var authState: AuthState = .unauthenticated
  private let authService: AuthServiceProtocol

  init(authService: AuthServiceProtocol) {
    self.authService = authService
  }

  func register(_ name: String, _ email: String, _ password: String) -> Result<User, AuthErrors> {
    let data = RegisterData(
      name: name,
      email: email,
      password: password
    )

    do {
      let user = try authService.register(data)
      authState = .authenticated(user)
      return .success(user)
    } catch let error as AuthErrors {
      return .failure(error)
    } catch {
      return .failure(.unknown)
    }
  }

  func login(_ email: String, _ password: String) -> Result<User, AuthErrors> {
    let data = LoginData(
      email: email,
      password: password
    )

    do {
      let user = try authService.login(data)
      authState = .authenticated(user)
      return .success(user)
    } catch let error as AuthErrors {
      return .failure(error)
    } catch {
      return .failure(.unknown)
    }
  }

  func logout() {
    authService.logout()
    authState = .unauthenticated
  }
}
