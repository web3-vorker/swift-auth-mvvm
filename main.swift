let storage = UserStorage()
let service = AuthService(userStorage: storage)
let viewModel = AuthViewModel(authService: service)
let consoleView = ConsoleView(viewModel: viewModel)

consoleView.start()
