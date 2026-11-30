library(shiny)
library(bslib)
library(thematic)

thematic::thematic_on()
imageToggle <- '<script type="text/javascript">
  const toggler = document.getElementsByTagName("button");
  const navImage = document.querySelector("#navImage");
  })
  </script>
  '

apps <- jsonlite::read_json("apps.json")

app_links <- function(panel) {
  tiles <- lapply(apps[[panel]], function(app) {
    card(
      card_body(
        a(app$name, href = app$url, class = "stretched-link fw-semibold"),
        if (!is.null(app$description) && nzchar(app$description)) {
          p(app$description, class = "text-muted small mb-0")
        }
      )
    )
  })

  div(style = "margin: 0 12.5%;",
    do.call(layout_column_wrap, c(
      list(width = "280px", fill = FALSE, heights_equal = "row"),
      tiles
    ))
  )
}

ui <- page_navbar(
  title = "MRC BSU Shiny Apps Index",
  fillable=FALSE,
  tags$head(tags$style("a {
        margin-bottom: 5px;
      }"
    )
  ),
  theme=bs_theme(version = 5, bootswatch = "minty"),
  nav_panel(
    title="MRC BSU Applications",
    a(href="https://www.mrc-bsu.cam.ac.uk/",
    class="navImageLink",
    style="text-decoration: none;",
    img(id="headerImage",
      src="images/bsu_cam_logo_ukri.png",
        width="50%",
        style="align-self:center;")
        ),
    h3("Below is an index of Shiny applications developed by researchers at the MRC BSU at Cambridge University.", align="center"),
    app_links("panel1")
  ),
  nav_panel(
    title = "Covid-19 Support",
    img(
      id = "header_image",
      src = "images/bsu_cam_logo_ukri.png",
      width = "50%",
      style = "align-self:center;"
    ),
    h3("BSU Support during the Covid-19 Pandemic", align = "center"),
    p(
      'These applications are no longer being actively worked on, but showcase our collective efforts in leveraging predictive analysis to combat the Covid-19 pandemic.',
      style = "font-size:12px; width:75%; align-self:center;"
    ),
    app_links("panel2")
  ),
  nav_spacer(),
  nav_item(
    p(
      icon("copyright"), 
      paste(format(Sys.Date(), "%Y"), " Cambridge University"), 
      align="center", style="font-size: 10px; margin:auto;")
    ),
  # nav_item(
  #   input_dark_mode(id ="mode", mode="light"),
  #   textOutput("mode")
  # ),
  # tags$body(
  #   tags$script(type="text/javascript",
  #     'const toggleButton = $("button")[0];
  #     console.log(toggleButton.attributes)
  #     toggleButton.addEventListener("click", function(e){
  #       console.log(e);
  #     }, false);'
  #   )
  # )
  footer = HTML('<footer style="font-size:12px; width:100%; text-align:center;">If you encounter any problems with any of the apps, please contact <a href="mailto:bsu.software@mrc-bsu.cam.ac.uk">bsu.software@mrc-bsu.cam.ac.uk</a> provide a thorough description of the issue, the application you are having issues with, your name, the date and time of the issue, and we will correct it as soon as we are able to.</footer>')
)
# Define server logic required to draw a histogram
server <- function(input, output) {
  
}

shinyApp(ui = ui, server = server)