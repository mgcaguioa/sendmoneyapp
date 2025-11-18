# SNDR (MyWalletApp)

A clean-architecture Flutter application that simulates simple authentication, wallet balance, transaction history, and send-money functionality using Cubit (Flutter Bloc) for state management.  
This app includes full unit tests and widget tests.

---

## 🚀 Features

### 🔐 Authentication
- Simple username/password login `(user/1234)`
- Logout from any page

### 💰 Wallet Dashboard
- Display wallet balance
- Toggle balance visibility
- Navigate to:
    - **Send Money**
    - **Transaction History**

### 💸 Send Money
- Enter amount
- Submit send money request
- Success/Failure bottom sheet
- Navigation behavior included

### 📜 Transaction History
- Shows full list of mock transactions
- Icons for debit/credit
- Formatted dates and amounts
- Logout available

### 🧪 Test Coverage
- Unit tests for all usecases
- Cubit tests
- Widget tests for all pages
- Navigation tests
- Mocked Bloc & HTTP data source

---

## 🚀 Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/mgcaguioa/sendmoneyapp.git
```

### 2. Open in Android Studio
Use **Android Studio Iguana or newer**.

### 3. Build & Run
Just run the app from Android Studio—Gradle will handle dependencies automatically.

---

## 🧱 Tech Stack

- **Flutter** (3.x)
- **Dart**
- **Cubit (Flutter Bloc)**
- **GetIt** (Dependency Injection)
- **Mocktail** + **bloc_test** (Testing)
- **Intl** (Currency formatting)
- **Clean Architecture**

---

## 🏛 Clean Architecture Overview
```
lib/
├── core/
│ ├── errors/
│ ├── usecases/
│ ├── utils/
│ └── widgets/
│
├── features/
│ ├── auth/
│ └── wallet/
│
├── injection_container.dart
├── main.dart
└── routes.dart
```

---

## 📦 API Endpoints (Mock)

Using **my-json-server.typicode.com**:

### 📜 Get Transactions (GET)
https://my-json-server.typicode.com/mgcaguioa/mock-data/wallet_txn

### 💰 Get Wallet Balance (GET)
https://my-json-server.typicode.com/mgcaguioa/mock-data/wallet

### 💸 Send Money (POST)
https://my-json-server.typicode.com/mgcaguioa/mock-data/wallet_txn

Body:
{
"amount": 250
}

---

## 🧪 Running Tests

### Run ALL tests
flutter test

---

## 📚 What is Tested?

### ✔ Unit Tests
- Login
- GetBalance
- SendMoney
- GetTxnList

### ✔ Cubit Tests
- AuthCubit
- WalletCubit

### ✔ Widget Tests
- LoginPage
- WalletPage
- SendMoneyPage
- TxnHistoryPage

### ✔ Navigation Tests
- Login → Wallet
- Wallet → Transactions
- Wallet → Send Money
- Logout → Login

All navigation tests use a `MultiBlocProvider` wrapper.

---

## 🔌 Dependency Injection

All dependencies are registered using **GetIt**:
`lib/injection_container.dart`

## 📄 Notes

- This project uses mock external API so transactions do not persist.
- Custom UI widgets included: AppTextFormField, AppFilledButton.
- Fully compatible for future backend migration.