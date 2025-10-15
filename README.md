# chat_app

Simple Chat App (Flutter + Firebase)

This is a real-time chat application built with Flutter and Firebase.
It allows users to register, log in, and exchange messages instantly.
The app uses Firestore for data storage and Firebase Authentication for secure user access.

🚀 Features

🔐 User Authentication (Sign Up & Login)

👥 User Management – store user info in Firestore

💬 Real-Time Messaging – send and receive messages instantly

🎨 Dynamic UI – different message alignment and color for sender/receiver

📊 Home Screen Counter – displays total registered users

🧩 Clean Architecture – separated into models, services, and UI layers

Development Approach

The app was built following a clear thought process:

User Journey Mapping – defined the app flow from login to chatting

Data Modeling – created Firestore collections for users and messages

Service Layer Design – handled all Firebase operations (auth, CRUD)

UI Implementation – built responsive screens and connected them to services

🛠️ Technologies Used

Flutter

Firebase Authentication

Cloud Firestore

Provider / Riverpod (optional, depending on what you used)

📱 Screens

Auth Screen: Login & Sign Up

Home Screen: Displays all users and total count

Chat Screen: Real-time conversation with message differentiation