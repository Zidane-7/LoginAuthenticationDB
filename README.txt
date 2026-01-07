========================================
JDBC LOGIN DEMO - SETUP GUIDE
========================================

PROJECT STRUCTURE:
------------------
LoginDemo
├── src
│   └── com.demo
│       ├── DBConnection.java
│       ├── LoginServlet.java
│       └── LogoutServlet.java
├── WebContent
│   ├── login.jsp
│   ├── welcome.jsp
│   └── WEB-INF
│       ├── web.xml
│       └── lib
│           ├── mysql-connector-j-8.3.0.jar
│           └── javax.servlet-api-3.1.0.jar

STEP 1: SETUP DATABASE
----------------------
Open MySQL and run:

CREATE DATABASE authdb;
USE authdb;
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE,
    password VARCHAR(50)
);
INSERT INTO users(username, password)
VALUES ('admin', '1234');

STEP 2: UPDATE PASSWORD
-----------------------
Edit src/com/demo/DBConnection.java
Change PASSWORD to match your MySQL root password

STEP 3: BUILD & DEPLOY
----------------------
Run: deploy.bat

STEP 4: START TOMCAT
--------------------
Run: start-tomcat.bat

STEP 5: ACCESS APPLICATION
--------------------------
URL: http://localhost:8080/LoginDemo/
Username: admin
Password: 1234

========================================
