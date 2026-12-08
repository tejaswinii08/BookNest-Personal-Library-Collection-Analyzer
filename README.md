# 📚 BookNest – Personal Library & Collection Analyzer

## 📌 Project Overview

BookNest is an interactive web-based application developed using R Programming and Shiny to manage, organize, and analyze a personal book collection.

The application allows users to explore their library, search and filter books, track reading status, view book ratings, and analyze reading patterns through interactive charts and tables.

It also provides an option to add new books to the collection, making it easier to maintain and update personal library records.

## 🎯 Objectives

- Organize and manage personal book collections.
- Track reading progress and book status.
- Analyze books based on genres and publication years.
- Monitor book ratings and reading preferences.
- Identify top-rated books and popular authors.
- Provide useful insights into personal reading habits.

## 🛠️ Technologies Used

- **R Programming** – Data processing and analysis.
- **R Shiny** – Interactive web application development.
- **shinydashboard** – Dashboard layout and design.
- **dplyr** – Data manipulation and analysis.
- **ggplot2** – Data visualization.
- **Plotly** – Interactive charts.
- **DT** – Interactive data tables.
- **readr** – Data importing.
- **CSV** – Book collection storage.

## ✨ Key Features

- **Dashboard:** Displays total books, books read, currently reading, and average book rating.
- **My Library:** View and explore the complete book collection.
- **Search and Filter:** Search books by title or author and filter by genre, reading status, and minimum rating.
- **Book Analysis:** Analyze genres, authors, ratings, and publication years.
- **Top-Rated Books:** Display the highest-rated books in the collection.
- **Reading Status:** Track books as Read, Reading, or Unread.
- **Add Book:** Add new books with details such as title, author, genre, publication year, rating, and reading status.
- **Library Insights:** Generate useful information about reading progress and popular genres.
- **Interactive Visualizations:** Explore book statistics through interactive charts and tables.

## 📊 Dashboard Modules

1. **Dashboard** – Displays library statistics and graphical summaries.
2. **My Library** – Search, filter, and explore books.
3. **Book Analysis** – View author statistics, genre statistics, and top-rated books.
4. **Add Book** – Add new books to the personal collection.
5. **About** – Provides project information, objectives, and technologies used.

## 📈 Data Visualization

BookNest provides the following interactive visualizations:

- Books by Genre – Shows the number of books in each genre.
- Reading Status – Displays the distribution of Read, Reading, and Unread books.
- Rating Distribution – Represents the distribution of book ratings.
- Books by Publication Year – Shows the number of books based on publication year.

## 📁 Dataset Details

The application uses a CSV file named `personal_library_books.csv` to store book information.

| Column | Description |
|---|---|
| Book_ID | Unique book identification |
| Title | Name of the book |
| Author | Book author |
| Genre | Book category |
| Year | Publication year |
| Rating | Book rating out of 5 |
| Status | Read, Reading, or Unread |

## 📁 Project Structure

```text
BookNest/
│
├── app.R
├── PersonalLibrary.R
├── personal_library_books.csv
└── README.md
```

## ⚙️ Installation and Setup

### Step 1: Install R and RStudio

Download and install R and RStudio on your computer.

### Step 2: Install Required Packages

Run the following commands in RStudio:

```r
install.packages("shiny")
install.packages("shinydashboard")
install.packages("DT")
install.packages("ggplot2")
install.packages("dplyr")
install.packages("plotly")
install.packages("readr")
```

### Step 3: Download the Project

Clone or download this repository from GitHub.

### Step 4: Add the Dataset

Place `personal_library_books.csv` in the same folder as the application file.

### Step 5: Run the Application

Open the project folder in RStudio and execute:

```r
shiny::runApp()
```

The BookNest dashboard will open in your default web browser.

## 🌟 Applications

- Personal book collection management.
- Reading progress tracking.
- Book rating and genre analysis.
- Monitoring reading habits.
- Organizing books based on categories.
- Exploring personal library statistics.

## 🔮 Future Enhancements

- Book cover image integration.
- ISBN-based book information retrieval.
- Reading goal tracking.
- Monthly and yearly reading reports.
- Export library reports as PDF or Excel.
- Cloud-based library synchronization.
- Personalized book recommendations.

## 👩‍💻 Developer

**Tejaswini B**

B.Tech – Artificial Intelligence and Data Science

## 📜 License

This project is developed for educational and academic purposes.
