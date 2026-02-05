final class ConsoleView {
  // Console UI for the auth flow.
  private let viewModel: AuthViewModel

  init(viewModel: AuthViewModel) {
    self.viewModel = viewModel
  }

  private func showMenu() {
    print("""
    1 - Регистрация
    2 - Вход
    3 - Выход из аккаунта
    0 - Завершить
    """)
  }

  private func printState() {
    switch viewModel.authState {
    case .unauthenticated:
      print("Статус: не авторизован")
    case .authenticated(let user):
      print("Статус: авторизован как \(user.name)")
    }
  }

  private func handleRegister() {
    print("Имя: ")
    guard let name = readLine(), !name.isEmpty else {
      print("Имя не может быть пустым")
      return
    }

    print("Email: ")
    guard let email = readLine(), !email.isEmpty else {
      print("Email не может быть пустым")
      return
    }

    print("Пароль: ")
    guard let password = readLine(), !password.isEmpty else {
      print("Пароль не может быть пустым")
      return
    }

    let result = viewModel.register(name, email, password)
    switch result {
    case .success:
      print("Пользователь \(name) зарегистрирован")
    case .failure(.userAlreadyExists):
      print("Пользователь с таким email уже существует")
    default:
      print("Произошла неизвестная ошибка")
    }
  }

  private func handleLogin() {
    print("Email: ")
    guard let email = readLine(), !email.isEmpty else {
      print("Email не может быть пустым")
      return
    }

    print("Пароль: ")
    guard let password = readLine(), !password.isEmpty else {
      print("Пароль не может быть пустым")
      return
    }

    let result = viewModel.login(email, password)
    switch result {
    case .success:
      print("Вы вошли в свой аккаунт")
    case .failure(.userNotFound):
      print("Пользователь не найден")
    case .failure(.invalidCredentials):
      print("Неверные данные")
    default:
      print("Произошла неизвестная ошибка")
    }
  }

  func start() {
    var isRunning = true

    while isRunning {
      showMenu()

      guard let input = readLine() else { continue }

      switch input {
      case "1":
        handleRegister()
        printState()
      case "2":
        handleLogin()
        printState()
      case "3":
        viewModel.logout()
        print("Вы вышли из аккаунта")
        printState()
      case "0":
        isRunning = false
      default:
        print("Неверный выбор")
      }
    }
  }
}
