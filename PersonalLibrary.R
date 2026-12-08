# ============================================================
# BOOKNEST
# Personal Library & Collection Analyzer
# ============================================================

library(shiny)
library(shinydashboard)
library(DT)
library(ggplot2)
library(dplyr)
library(plotly)
library(readr)

# ------------------------------------------------------------
# LOAD DATA
# ------------------------------------------------------------

file_name <- "personal_library_books.csv"

if (!file.exists(file_name)) {
  stop(
    paste0(
      "CSV file not found!\n\n",
      "Please place 'personal_library_books.csv' in the same folder as app.R."
    )
  )
}

books <- read.csv(
  file_name,
  stringsAsFactors = FALSE
)

# Make sure columns have correct types
books$Year <- as.numeric(books$Year)
books$Rating <- as.numeric(books$Rating)

# ------------------------------------------------------------
# USER INTERFACE
# ------------------------------------------------------------

ui <- dashboardPage(
  
  # ----------------------------------------------------------
  # HEADER
  # ----------------------------------------------------------
  
  dashboardHeader(
    title = "📚 BookNest"
  ),
  
  # ----------------------------------------------------------
  # SIDEBAR
  # ----------------------------------------------------------
  
  dashboardSidebar(
    
    sidebarMenu(
      
      menuItem(
        "Dashboard",
        tabName = "dashboard",
        icon = icon("home")
      ),
      
      menuItem(
        "My Library",
        tabName = "library",
        icon = icon("book")
      ),
      
      menuItem(
        "Book Analysis",
        tabName = "analysis",
        icon = icon("chart-column")
      ),
      
      menuItem(
        "Add Book",
        tabName = "addbook",
        icon = icon("plus-circle")
      ),
      
      menuItem(
        "About",
        tabName = "about",
        icon = icon("circle-info")
      )
    )
  ),
  
  # ----------------------------------------------------------
  # BODY
  # ----------------------------------------------------------
  
  dashboardBody(
    
    # --------------------------------------------------------
    # CUSTOM CSS
    # --------------------------------------------------------
    
    tags$head(
      
      tags$style(HTML("
      
        /* Main background */
        .content-wrapper,
        .right-side {
          background-color: #f5f7fb;
        }

        /* Header */
        .skin-blue .main-header .logo {
          background-color: #4b2e83;
          font-weight: bold;
          font-size: 22px;
        }

        .skin-blue .main-header .navbar {
          background-color: #6c4ab6;
        }

        /* Sidebar */
        .skin-blue .main-sidebar {
          background-color: #24243e;
        }

        .skin-blue .sidebar-menu > li.active > a,
        .skin-blue .sidebar-menu > li:hover > a {
          background-color: #4b2e83;
          border-left-color: #b39ddb;
        }

        /* Boxes */
        .small-box {
          border-radius: 15px;
          box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

        .box {
          border-radius: 12px;
          border-top: 3px solid #6c4ab6;
          box-shadow: 0 3px 10px rgba(0,0,0,0.06);
        }

        /* Dashboard title */
        .dashboard-title {
          font-size: 30px;
          font-weight: bold;
          color: #3b275f;
          margin-bottom: 5px;
        }

        .dashboard-subtitle {
          color: #666;
          font-size: 16px;
          margin-bottom: 20px;
        }

        /* Cards */
        .info-card {
          background: white;
          border-radius: 14px;
          padding: 20px;
          box-shadow: 0 3px 12px rgba(0,0,0,0.08);
          margin-bottom: 20px;
        }

        .info-card h3 {
          color: #4b2e83;
          font-weight: bold;
        }

        /* Buttons */
        .btn-primary {
          background-color: #6c4ab6;
          border-color: #6c4ab6;
        }

        .btn-primary:hover {
          background-color: #4b2e83;
          border-color: #4b2e83;
        }

        /* Tables */
        table.dataTable thead th {
          background-color: #4b2e83;
          color: white;
        }

        /* Welcome panel */
        .welcome-panel {
          background: linear-gradient(
            135deg,
            #4b2e83,
            #7e57c2
          );
          color: white;
          padding: 30px;
          border-radius: 15px;
          margin-bottom: 25px;
          box-shadow: 0 5px 15px rgba(0,0,0,0.12);
        }

        .welcome-panel h2 {
          margin-top: 0;
          font-weight: bold;
        }

        /* Add book form */
        .form-box {
          background: white;
          padding: 25px;
          border-radius: 15px;
          box-shadow: 0 3px 12px rgba(0,0,0,0.08);
        }

      "))
    ),
    
    # ========================================================
    # DASHBOARD TAB
    # ========================================================
    
    tabItems(
      
      tabItem(
        tabName = "dashboard",
        
        div(
          class = "welcome-panel",
          
          h2("📚 Welcome to BookNest"),
          
          p(
            "Your interactive personal library and reading analytics dashboard."
          ),
          
          p(
            "Explore your books, track reading progress and discover your collection."
          )
        ),
        
        fluidRow(
          
          # Total books
          valueBoxOutput(
            "total_books",
            width = 3
          ),
          
          # Books read
          valueBoxOutput(
            "books_read",
            width = 3
          ),
          
          # Currently reading
          valueBoxOutput(
            "currently_reading",
            width = 3
          ),
          
          # Average rating
          valueBoxOutput(
            "average_rating",
            width = 3
          )
        ),
        
        fluidRow(
          
          box(
            title = "📊 Books by Genre",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            plotlyOutput(
              "genre_chart",
              height = "350px"
            )
          ),
          
          box(
            title = "📖 Reading Status",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            plotlyOutput(
              "status_chart",
              height = "350px"
            )
          )
        ),
        
        fluidRow(
          
          box(
            title = "⭐ Rating Distribution",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            plotlyOutput(
              "rating_chart",
              height = "350px"
            )
          ),
          
          box(
            title = "📅 Books by Publication Year",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            plotlyOutput(
              "year_chart",
              height = "350px"
            )
          )
        )
      ),
      
      # ======================================================
      # LIBRARY TAB
      # ======================================================
      
      tabItem(
        tabName = "library",
        
        h2(
          class = "dashboard-title",
          "📚 My Library"
        ),
        
        p(
          class = "dashboard-subtitle",
          "Search, filter and explore your complete book collection."
        ),
        
        fluidRow(
          
          box(
            title = "🔎 Search & Filter",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            fluidRow(
              
              column(
                4,
                
                textInput(
                  "search_book",
                  "Search title or author:",
                  placeholder = "Type a title or author..."
                )
              ),
              
              column(
                3,
                
                selectInput(
                  "filter_genre",
                  "Genre:",
                  choices = c("All Genres", sort(unique(books$Genre)))
                )
              ),
              
              column(
                3,
                
                selectInput(
                  "filter_status",
                  "Reading Status:",
                  choices = c(
                    "All Status",
                    sort(unique(books$Status))
                  )
                )
              ),
              
              column(
                2,
                
                sliderInput(
                  "rating_filter",
                  "Minimum Rating:",
                  min = 0,
                  max = 5,
                  value = 0,
                  step = 0.1
                )
              )
            )
          )
        ),
        
        fluidRow(
          
          box(
            title = "📖 Book Collection",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            DTOutput("library_table")
          )
        )
      ),
      
      # ======================================================
      # ANALYSIS TAB
      # ======================================================
      
      tabItem(
        tabName = "analysis",
        
        h2(
          class = "dashboard-title",
          "📊 Book Analysis"
        ),
        
        p(
          class = "dashboard-subtitle",
          "Explore statistics and insights from your personal library."
        ),
        
        fluidRow(
          
          box(
            title = "🏆 Top Rated Books",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            DTOutput("top_books")
          ),
          
          box(
            title = "✍️ Authors in Your Collection",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            DTOutput("author_table")
          )
        ),
        
        fluidRow(
          
          box(
            title = "📚 Genre Statistics",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            DTOutput("genre_table")
          )
        ),
        
        fluidRow(
          
          box(
            title = "💡 Library Insights",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            uiOutput("library_insights")
          )
        )
      ),
      
      # ======================================================
      # ADD BOOK TAB
      # ======================================================
      
      tabItem(
        tabName = "addbook",
        
        h2(
          class = "dashboard-title",
          "➕ Add a New Book"
        ),
        
        p(
          class = "dashboard-subtitle",
          "Add a new book to your personal collection."
        ),
        
        fluidRow(
          
          column(
            width = 8,
            
            div(
              class = "form-box",
              
              textInput(
                "new_id",
                "Book ID:",
                value = ""
              ),
              
              textInput(
                "new_title",
                "Book Title:",
                value = ""
              ),
              
              textInput(
                "new_author",
                "Author:",
                value = ""
              ),
              
              selectInput(
                "new_genre",
                "Genre:",
                choices = c(
                  "Adventure",
                  "Children",
                  "Classic",
                  "Dystopian",
                  "Drama",
                  "Fantasy",
                  "Finance",
                  "Historical",
                  "Horror",
                  "Memoir",
                  "Mystery",
                  "Romance",
                  "Science Fiction",
                  "Self-Help",
                  "Thriller"
                )
              ),
              
              numericInput(
                "new_year",
                "Publication Year:",
                value = 2024,
                min = 1000,
                max = 2100
              ),
              
              sliderInput(
                "new_rating",
                "Rating:",
                min = 0,
                max = 5,
                value = 4,
                step = 0.1
              ),
              
              selectInput(
                "new_status",
                "Reading Status:",
                choices = c(
                  "Read",
                  "Reading",
                  "Unread"
                )
              ),
              
              actionButton(
                "add_book_button",
                "Add Book",
                icon = icon("plus"),
                class = "btn-primary"
              ),
              
              br(),
              br(),
              
              textOutput("add_message")
            )
          ),
          
          column(
            width = 4,
            
            div(
              class = "info-card",
              
              h3("📌 BookNest"),
              
              p(
                "Use this section to add a new book to your collection."
              ),
              
              tags$hr(),
              
              h4("Required details"),
              
              tags$ul(
                tags$li("Book ID"),
                tags$li("Title"),
                tags$li("Author"),
                tags$li("Genre"),
                tags$li("Publication Year"),
                tags$li("Rating"),
                tags$li("Reading Status")
              )
            )
          )
        )
      ),
      
      # ======================================================
      # ABOUT TAB
      # ======================================================
      
      tabItem(
        tabName = "about",
        
        div(
          class = "welcome-panel",
          
          h2("📚 About BookNest"),
          
          p(
            "BookNest is a Personal Library & Collection Analyzer developed using R and Shiny."
          )
        ),
        
        fluidRow(
          
          box(
            title = "🎯 Project Objective",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            p(
              "The objective of this project is to manage and analyze "
              ,"a personal collection of books using R."
            ),
            
            p(
              "The system reads book information from a CSV file, "
              ,"organizes the information and presents useful statistics "
              ,"through an interactive dashboard."
            )
          ),
          
          box(
            title = "🛠 Technologies Used",
            status = "primary",
            solidHeader = TRUE,
            width = 6,
            
            tags$ul(
              tags$li("R Programming"),
              tags$li("R Shiny"),
              tags$li("shinydashboard"),
              tags$li("ggplot2"),
              tags$li("Plotly"),
              tags$li("dplyr"),
              tags$li("DT"),
              tags$li("CSV Data")
            )
          )
        ),
        
        fluidRow(
          
          box(
            title = "📌 Main Features",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            tags$ul(
              tags$li("Read book data from CSV"),
              tags$li("Convert and work with list-based data"),
              tags$li("Search and filter books"),
              tags$li("Analyze reading status"),
              tags$li("Analyze genres"),
              tags$li("Analyze ratings"),
              tags$li("View top-rated books"),
              tags$li("Add new books"),
              tags$li("Interactive charts and tables")
            )
          )
        )
      )
    )
  )
)

# ============================================================
# SERVER
# ============================================================

server <- function(input, output, session) {
  
  # ----------------------------------------------------------
  # REACTIVE DATA
  # ----------------------------------------------------------
  
  book_data <- reactiveVal(books)
  
  # ----------------------------------------------------------
  # DASHBOARD VALUE BOXES
  # ----------------------------------------------------------
  
  output$total_books <- renderValueBox({
    
    valueBox(
      value = nrow(book_data()),
      subtitle = "Total Books",
      icon = icon("book"),
      color = "purple"
    )
  })
  
  output$books_read <- renderValueBox({
    
    count <- sum(
      book_data()$Status == "Read",
      na.rm = TRUE
    )
    
    valueBox(
      value = count,
      subtitle = "Books Read",
      icon = icon("circle-check"),
      color = "green"
    )
  })
  
  output$currently_reading <- renderValueBox({
    
    count <- sum(
      book_data()$Status == "Reading",
      na.rm = TRUE
    )
    
    valueBox(
      value = count,
      subtitle = "Currently Reading",
      icon = icon("book-open"),
      color = "yellow"
    )
  })
  
  output$average_rating <- renderValueBox({
    
    avg <- round(
      mean(book_data()$Rating, na.rm = TRUE),
      2
    )
    
    valueBox(
      value = paste0(avg, " / 5"),
      subtitle = "Average Rating",
      icon = icon("star"),
      color = "blue"
    )
  })
  
  # ----------------------------------------------------------
  # GENRE CHART
  # ----------------------------------------------------------
  
  output$genre_chart <- renderPlotly({
    
    genre_data <- book_data() %>%
      count(Genre, sort = TRUE)
    
    p <- ggplot(
      genre_data,
      aes(
        x = reorder(Genre, n),
        y = n,
        text = paste(
          "Genre:", Genre,
          "<br>Books:", n
        )
      )
    ) +
      
      geom_col() +
      
      coord_flip() +
      
      labs(
        x = "Genre",
        y = "Number of Books"
      ) +
      
      theme_minimal(base_size = 13)
    
    ggplotly(
      p,
      tooltip = "text"
    )
  })
  
  # ----------------------------------------------------------
  # STATUS CHART
  # ----------------------------------------------------------
  
  output$status_chart <- renderPlotly({
    
    status_data <- book_data() %>%
      count(Status)
    
    p <- ggplot(
      status_data,
      aes(
        x = "",
        y = n,
        fill = Status,
        text = paste(
          "Status:", Status,
          "<br>Books:", n
        )
      )
    ) +
      
      geom_col(width = 1) +
      
      coord_polar("y") +
      
      labs(
        x = NULL,
        y = NULL
      ) +
      
      theme_void()
    
    ggplotly(
      p,
      tooltip = "text"
    )
  })
  
  # ----------------------------------------------------------
  # RATING CHART
  # ----------------------------------------------------------
  
  output$rating_chart <- renderPlotly({
    
    p <- ggplot(
      book_data(),
      aes(
        x = Rating
      )
    ) +
      
      geom_histogram(
        binwidth = 0.2,
        boundary = 0
      ) +
      
      labs(
        x = "Rating",
        y = "Number of Books"
      ) +
      
      theme_minimal(base_size = 13)
    
    ggplotly(p)
  })
  
  # ----------------------------------------------------------
  # YEAR CHART
  # ----------------------------------------------------------
  
  output$year_chart <- renderPlotly({
    
    year_data <- book_data() %>%
      count(Year)
    
    p <- ggplot(
      year_data,
      aes(
        x = Year,
        y = n,
        text = paste(
          "Year:", Year,
          "<br>Books:", n
        )
      )
    ) +
      
      geom_col() +
      
      labs(
        x = "Publication Year",
        y = "Number of Books"
      ) +
      
      theme_minimal(base_size = 13)
    
    ggplotly(
      p,
      tooltip = "text"
    )
  })
  
  # ----------------------------------------------------------
  # FILTERED LIBRARY
  # ----------------------------------------------------------
  
  filtered_books <- reactive({
    
    data <- book_data()
    
    # Search
    if (
      !is.null(input$search_book) &&
      input$search_book != ""
    ) {
      
      search_text <- tolower(
        input$search_book
      )
      
      data <- data[
        grepl(
          search_text,
          tolower(data$Title),
          fixed = TRUE
        ) |
          grepl(
            search_text,
            tolower(data$Author),
            fixed = TRUE
          ),
      ]
    }
    
    # Genre filter
    if (
      !is.null(input$filter_genre) &&
      input$filter_genre != "All Genres"
    ) {
      
      data <- data[
        data$Genre == input$filter_genre,
      ]
    }
    
    # Status filter
    if (
      !is.null(input$filter_status) &&
      input$filter_status != "All Status"
    ) {
      
      data <- data[
        data$Status == input$filter_status,
      ]
    }
    
    # Rating filter
    if (!is.null(input$rating_filter)) {
      
      data <- data[
        data$Rating >= input$rating_filter,
      ]
    }
    
    data
  })
  
  # ----------------------------------------------------------
  # LIBRARY TABLE
  # ----------------------------------------------------------
  
  output$library_table <- renderDT({
    
    datatable(
      filtered_books(),
      rownames = FALSE,
      
      filter = "top",
      
      options = list(
        pageLength = 10,
        scrollX = TRUE,
        autoWidth = TRUE
      ),
      
      selection = "single"
    )
  })
  
  # ----------------------------------------------------------
  # TOP RATED BOOKS
  # ----------------------------------------------------------
  
  output$top_books <- renderDT({
    
    top <- book_data() %>%
      arrange(
        desc(Rating)
      ) %>%
      select(
        Title,
        Author,
        Genre,
        Rating,
        Status
      ) %>%
      head(10)
    
    datatable(
      top,
      rownames = FALSE,
      options = list(
        pageLength = 10
      )
    )
  })
  
  # ----------------------------------------------------------
  # AUTHOR TABLE
  # ----------------------------------------------------------
  
  output$author_table <- renderDT({
    
    author_data <- book_data() %>%
      count(
        Author,
        sort = TRUE
      ) %>%
      rename(
        Books = n
      )
    
    datatable(
      author_data,
      rownames = FALSE,
      options = list(
        pageLength = 10
      )
    )
  })
  
  # ----------------------------------------------------------
  # GENRE TABLE
  # ----------------------------------------------------------
  
  output$genre_table <- renderDT({
    
    genre_data <- book_data() %>%
      group_by(Genre) %>%
      summarise(
        Books = n(),
        Average_Rating = round(
          mean(Rating, na.rm = TRUE),
          2
        ),
        .groups = "drop"
      ) %>%
      arrange(
        desc(Books)
      )
    
    datatable(
      genre_data,
      rownames = FALSE,
      options = list(
        pageLength = 15
      )
    )
  })
  
  # ----------------------------------------------------------
  # LIBRARY INSIGHTS
  # ----------------------------------------------------------
  
  output$library_insights <- renderUI({
    
    data <- book_data()
    
    total <- nrow(data)
    
    read_count <- sum(
      data$Status == "Read",
      na.rm = TRUE
    )
    
    reading_count <- sum(
      data$Status == "Reading",
      na.rm = TRUE
    )
    
    unread_count <- sum(
      data$Status == "Unread",
      na.rm = TRUE
    )
    
    highest_rated <- data %>%
      arrange(
        desc(Rating)
      ) %>%
      slice(1)
    
    popular_genre <- data %>%
      count(Genre, sort = TRUE) %>%
      slice(1)
    
    div(
      class = "info-card",
      
      h3("💡 Your Library Insights"),
      
      tags$ul(
        
        tags$li(
          strong("Total books: "),
          total
        ),
        
        tags$li(
          strong("Books completed: "),
          read_count
        ),
        
        tags$li(
          strong("Currently reading: "),
          reading_count
        ),
        
        tags$li(
          strong("Unread books: "),
          unread_count
        ),
        
        tags$li(
          strong("Highest-rated book: "),
          highest_rated$Title,
          " (",
          highest_rated$Rating,
          "/5)"
        ),
        
        tags$li(
          strong("Most represented genre: "),
          popular_genre$Genre,
          " (",
          popular_genre$n,
          " books)"
        )
      )
    )
  })
  
  # ----------------------------------------------------------
  # ADD BOOK
  # ----------------------------------------------------------
  
  observeEvent(
    input$add_book_button,
    {
      
      # Check required fields
      
      if (
        input$new_id == "" ||
        input$new_title == "" ||
        input$new_author == ""
      ) {
        
        output$add_message <- renderText(
          "⚠ Please fill in Book ID, Title and Author."
        )
        
        return()
      }
      
      # Check duplicate ID
      
      current_data <- book_data()
      
      if (
        input$new_id %in% current_data$Book_ID
      ) {
        
        output$add_message <- renderText(
          "⚠ This Book ID already exists."
        )
        
        return()
      }
      
      # Create new row
      
      new_book <- data.frame(
        
        Book_ID = input$new_id,
        
        Title = input$new_title,
        
        Author = input$new_author,
        
        Genre = input$new_genre,
        
        Year = input$new_year,
        
        Rating = input$new_rating,
        
        Status = input$new_status,
        
        stringsAsFactors = FALSE
      )
      
      # Add to reactive dataset
      
      updated_data <- rbind(
        current_data,
        new_book
      )
      
      book_data(updated_data)
      
      # Save updated CSV
      
      write.csv(
        updated_data,
        file_name,
        row.names = FALSE
      )
      
      output$add_message <- renderText(
        paste(
          "✓ Book '",
          input$new_title,
          "' was successfully added!",
          sep = ""
        )
      )
      
      # Clear fields
      
      updateTextInput(
        session,
        "new_id",
        value = ""
      )
      
      updateTextInput(
        session,
        "new_title",
        value = ""
      )
      
      updateTextInput(
        session,
        "new_author",
        value = ""
      )
      
      updateNumericInput(
        session,
        "new_year",
        value = 2024
      )
      
      updateSliderInput(
        session,
        "new_rating",
        value = 4
      )
    }
  )
}

# ============================================================
# RUN APPLICATION
# ============================================================

shinyApp(
  ui = ui,
  server = server
)