# Employee Directory App 

A high-performance Flutter mobile application designed to manage and display employee data. This project demonstrates the implementation of professional development practices, including API integration, local data persistence (caching), and clean architectural patterns.

##  Key Features
* **Live Data Fetching:** Retrieves real-time employee records from a RESTful API using the **Dio** package.
* **Offline Support (Caching):** Implements local storage using `shared_preferences`. Data is cached locally, allowing users to view the directory even without an internet connection.
* **Modern UI/UX:** Built with a sleek, purple-themed Material 3 design, featuring responsive layouts and a custom `EmployeeCard` widget.
* **Detailed View:** Provides a dedicated screen for each employee, displaying full profiles (ID, Salary, Age).
* **Robust Error Handling:** Features a global error management system that notifies users via SnackBars if server issues occur.

##  Tech Stack & Architecture
* **Framework:** Flutter & Dart
* **Network Layer:** [Dio](https://pub.dev/packages/dio) (for advanced HTTP requests and interceptors).
* **Local Persistence:** [Shared Preferences](https://pub.dev/packages/shared_preferences).
* **Design Pattern:** Clean Folder Structure (Models, Services, Widgets, and Screens) for scalability and maintainability.

##  Screenshots
|                      Home                                   | Employee Details | Error Handling |
|:-----------------------------------------------------------:| :---: | :---: |
| ![Home](screenshots/Home.png) | ![Details](screenshots/EmployeeDetails.png) | ![Error](screenshots/ErrorHandling.png) |

## Learning Outcomes
During the development of Phase 2, I focused on:

- Efficiently handling Asynchronous Programming in Dart.

- Data Serialization and Deserialization (converting complex JSON maps into typed Dart models).

- Implementing the Repository Pattern by separating data sources (Remote API vs. Local Cache).
---

Developed by: Rasha Emad
Computer Science Student at Tanta University | Aspiring Flutter Developer

My LinkedIN Profile:**[Rasha Emad](https://www.linkedin.com/in/rasha-emad-3a0165289?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app)**