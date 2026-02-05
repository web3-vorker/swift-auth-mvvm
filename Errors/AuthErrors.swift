enum AuthErrors: Error {
  case invalidCredentials
  case userAlreadyExists
  case userNotFound
  case unknown
}