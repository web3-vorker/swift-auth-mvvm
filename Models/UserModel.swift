// Persisted user entity.
struct User {
  let name: String
  let email: String
  let password: String
}

// Input data for registration.
struct RegisterData {
  let name: String
  let email: String
  let password: String
}

// Input data for login.
struct LoginData {
  let email: String
  let password: String
}
