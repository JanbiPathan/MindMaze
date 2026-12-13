# 🧠 MindMaze

**MindMaze** is a Java-based web application that brings together classic brain-teasing puzzles, logic games, user profiles, score tracking, and an admin management panel in one platform.

---

## 🎮 Games Included

- **Sudoku** (`sudoku.jsp`) — Easy, Medium, and Hard difficulties with timer, move counter, hints, validation, solution view, and browser Save/Load.
- **Word Search** (`makeWords.jsp`) — Interactive letter grid to find hidden words (`CAT`, `VAN`, `WAN`, `FAN`, `TAP`, `STAR`) with score tracking and completion confetti.
- **Sliding Puzzle** (`solvepuzzle.jsp`) — 3×3 tile-sliding puzzle with guaranteed-solvable shuffles and move counter.
- **Memory Flip** (`memory3.html`) — Multi-level card-matching game tracking levels, matches, and flips.
- **Muze Runner** (`mazerunner.jsp`) — HTML5 Canvas endless runner with obstacle jumping, collectible orbs, increasing speed, and local high score.
- **Tic Tac Toe** (`tic_tac_toe.jsp`) — Two-player OX Cross game with win highlighting and scoreboard.

---

## ✨ Key Features

- **User Authentication:** Sign up and login backed by `BCrypt` password hashing (`SignupServlet`, `LoginServlet`, `logoutServlet`).
- **Player Profile & Progress Tracking:** Logged-in players have their completed game records saved automatically via `POST /saveScore` (`SaveScoreServlet`) and displayed in `/profile` (`ProfileServlet`).
- **Dynamic Games Hub:** Browse games grouped by **Logic**, **Puzzle**, **Memory**, and **Strategy** via `/game` (`GameListServlet`).
- **Admin Panel:** Protected by role-based access control (`AdminAuthFilter`) and CSRF validation (`SecurityUtil`):
  - **Dashboard** (`/adminDashboard`) with total users, uploaded games, and active player counts.
  - **Manage Users** (`/manageUser`, `/editUser`, `/updateUser`, `/deleteUser`).
  - **Manage Games** (`/manageGame`, `/addGame`, `/editGame`, `/UpdateGame`, `/deleteGame`) with image uploads.
  - **Admin Settings** (`/adminSettings` / `setting.jsp`) to update admin name and password.

---

## 🛠️ Tech Stack

- **Backend:** Java 8, Java Servlet API 4.0, JDBC, `jbcrypt` 0.4
- **Frontend:** JSP, HTML5, CSS3, Vanilla JavaScript, HTML5 Canvas
- **Database:** MySQL (`mysql-connector-java` 8.0.33)
- **Build & Server:** Apache Maven, Apache Tomcat 9

---

## 📁 Project Structure

```text
MindMaze/
├── pom.xml
└── src/main/
    ├── java/com/mindmaze/
    │   ├── util/
    │   │   ├── AdminAuthFilter.java
    │   │   ├── DBConnection.java
    │   │   ├── SecurityUtil.java
    │   │   └── TestDBServlet.java
    │   ├── AddGameServlet.java
    │   ├── AdminSettingsServlet.java
    │   ├── DashboardServlet.java
    │   ├── DeleteGameServlet.java
    │   ├── DeleteUserServlet.java
    │   ├── EditGameServlet.java
    │   ├── EditUserServlet.java
    │   ├── GameListServlet.java
    │   ├── GameModel.java
    │   ├── LoginServlet.java
    │   ├── ManageGamesServlet.java
    │   ├── ManageUsersServlet.java
    │   ├── ProfileServlet.java
    │   ├── SaveScoreServlet.java
    │   ├── SignupServlet.java
    │   ├── UpdateGameServlet.java
    │   ├── UpdateUserServlet.java
    │   ├── UserModel.java
    │   └── logoutServlet.java
    └── webapp/
        ├── WEB-INF/web.xml
        ├── META-INF/context.xml
        ├── css/
        ├── image/
        ├── js/
        └── *.jsp / memory3.html
```

---

## ⚙️ Local Setup

### 1. Database Setup (MySQL)
Create a database named `mindmaze` with the tables expected by the application:

```sql
CREATE DATABASE IF NOT EXISTS mindmaze;
USE mindmaze;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',
    profile_pic VARCHAR(255) DEFAULT NULL
);

CREATE TABLE games (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL,
    description TEXT,
    filepath VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL,
    image VARCHAR(255)
);

CREATE TABLE game_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    level INT DEFAULT 1,
    correct_matches INT DEFAULT 0,
    flips INT DEFAULT 0,
    score INT DEFAULT 0,
    date_played TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (game_id) REFERENCES games(id) ON DELETE CASCADE
);
```

### 2. Environment Variables
`DBConnection` reads database configuration from environment variables (falling back to local defaults for URL and user):

- `MINDMAZE_DB_URL` (default: `jdbc:mysql://localhost:3306/mindmaze`)
- `MINDMAZE_DB_USER` (default: `janbi`)
- `MINDMAZE_DB_PASSWORD` (your MySQL password)

### 3. Build & Deploy
1. Build the WAR file with Maven:
   ```bash
   mvn clean package
   ```
2. Deploy `target/MindMaze-1.0-SNAPSHOT.war` to **Apache Tomcat 9** (`webapps/`).
3. Open `http://localhost:8080/MindMaze/` (configured in `META-INF/context.xml`).
