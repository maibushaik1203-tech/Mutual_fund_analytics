from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN
from pptx.enum.shapes import MSO_SHAPE
from pathlib import Path

# Project folder and output path
PROJECT = Path(__file__).resolve().parent.parent
OUTPUT = PROJECT / "reports" / "Mutual_Fund_Analytics_Presentation.pptx"

prs = Presentation()
prs.slide_width = Inches(13.33)
prs.slide_height = Inches(7.5)

# Theme colors
NAVY = RGBColor(20, 38, 70)
BLUE = RGBColor(40, 105, 180)
LIGHT = RGBColor(235, 242, 250)
DARK = RGBColor(45, 50, 60)
WHITE = RGBColor(255, 255, 255)
GREEN = RGBColor(35, 145, 105)

def add_bg(slide, color=WHITE):
    shape = slide.shapes.add_shape(
        MSO_SHAPE.RECTANGLE, 0, 0,
        prs.slide_width, prs.slide_height
    )
    shape.fill.solid()
    shape.fill.fore_color.rgb = color
    shape.line.fill.background()

def add_text(slide, text, x, y, w, h,
             size=22, color=DARK, bold=False,
             align=PP_ALIGN.LEFT):
    box = slide.shapes.add_textbox(
        Inches(x), Inches(y), Inches(w), Inches(h)
    )
    tf = box.text_frame
    tf.word_wrap = True
    tf.margin_left = Inches(0.08)
    tf.margin_right = Inches(0.08)
    tf.margin_top = Inches(0.05)

    p = tf.paragraphs[0]
    p.text = text
    p.alignment = align
    p.font.size = Pt(size)
    p.font.bold = bold
    p.font.color.rgb = color
    p.font.name = "Aptos"
    return box

def add_title(slide, title, subtitle=None):
    add_text(slide, title, 0.6, 0.35, 12, 0.65,
             28, NAVY, True)
    if subtitle:
        add_text(slide, subtitle, 0.65, 1.05, 12, 0.45,
                 14, BLUE)

def add_bullets(slide, items, x=0.9, y=1.8):
    for i, item in enumerate(items):
        add_text(slide, "• " + item, x, y + i*0.68,
                 11.5, 0.55, 19, DARK)

# Slide 1: Title
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide, NAVY)
add_text(slide, "MUTUAL FUND ANALYTICS",
         0.8, 2.0, 11.8, 0.9, 34, WHITE, True,
         PP_ALIGN.CENTER)
add_text(slide, "Data Analysis | Performance | Risk | Recommendations",
         1.0, 3.0, 11.3, 0.6, 19, WHITE,
         False, PP_ALIGN.CENTER)
add_text(slide, "CAPSTONE PROJECT PRESENTATION",
         1.0, 4.2, 11.3, 0.5, 17,
         RGBColor(150, 205, 255), True,
         PP_ALIGN.CENTER)

# Slide 2: Introduction
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Project Introduction")
add_bullets(slide, [
    "This project focuses on analysing mutual fund data.",
    "It studies fund returns, risk metrics and performance.",
    "It uses Python, SQL, Power BI and data analytics.",
    "The goal is to support data-driven fund comparison."
])

# Slide 3: Objectives
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Project Objectives")
add_bullets(slide, [
    "Collect and prepare mutual fund datasets.",
    "Clean and store data in a structured database.",
    "Explore fund performance and risk indicators.",
    "Build an interactive Power BI dashboard.",
    "Generate fund recommendations using scores."
])

# Slide 4: Tools and Technologies
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Tools and Technologies")
tools = [
    ("Python", "Data processing and analysis"),
    ("Pandas & NumPy", "Data cleaning and calculations"),
    ("SQLite", "Database management"),
    ("Matplotlib", "Data visualisation"),
    ("Power BI", "Interactive dashboard"),
    ("Jupyter Notebook", "Analysis and experimentation")
]
for i, (name, desc) in enumerate(tools):
    col = i % 2
    row = i // 2
    x = 0.8 + col * 6.1
    y = 1.65 + row * 1.65
    shape = slide.shapes.add_shape(
        MSO_SHAPE.ROUNDED_RECTANGLE,
        Inches(x), Inches(y), Inches(5.5), Inches(1.2)
    )
    shape.fill.solid()
    shape.fill.fore_color.rgb = LIGHT
    shape.line.color.rgb = BLUE
    add_text(slide, name, x+0.2, y+0.12, 5.1, 0.4,
             20, BLUE, True)
    add_text(slide, desc, x+0.2, y+0.58, 5.1, 0.4,
             15, DARK)

# Slide 5: Project Workflow
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Project Workflow")
add_bullets(slide, [
    "D1 – ETL Pipeline: Data extraction and preparation.",
    "D2 – SQLite Database: Structured data storage.",
    "D3 – EDA: Exploratory data analysis.",
    "D4 – Performance Metrics: Fund return and risk calculations.",
    "D5 – Power BI Dashboard: Interactive visual analysis.",
    "D6 – Advanced Analytics: VaR, cohort analysis and recommendations.",
    "D7 – Final Report and Presentation."
])

# Slide 6: Performance and Risk Metrics
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Performance and Risk Analysis")
add_bullets(slide, [
    "CAGR: Measures annualised fund growth.",
    "Sharpe Ratio: Evaluates return relative to risk.",
    "Alpha: Measures performance against a benchmark.",
    "Beta: Indicates sensitivity to market movements.",
    "Maximum Drawdown: Measures the largest observed decline.",
    "Expense Ratio: Represents the fund's operating cost."
])

# Slide 7: Advanced Analytics
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Advanced Analytics")
add_bullets(slide, [
    "Value at Risk (VaR) calculated using historical returns.",
    "95% VaR: 0.06% (absolute loss magnitude).",
    "99% VaR: 0.11% (absolute loss magnitude).",
    "Cohort analysis studies investor activity over time.",
    "Recommendation logic ranks funds using Fund_Score."
])

# Slide 8: Power BI Dashboard
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Power BI Dashboard")
add_bullets(slide, [
    "Page 1 – Fund Overview",
    "Page 2 – Performance Analysis",
    "Page 3 – Risk Analysis",
    "Page 4 – Fund Comparison",
    "Slicers support interactive filtering by scheme and AMFI code."
])

# Slide 9: Conclusion
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide)
add_title(slide, "Conclusion")
add_bullets(slide, [
    "The project combines data engineering and analytics.",
    "It provides fund performance and risk insights.",
    "The dashboard supports interactive fund comparison.",
    "The recommendation logic helps identify highly scored funds.",
    "The project demonstrates an end-to-end analytics workflow."
])

# Slide 10: Thank You
slide = prs.slides.add_slide(prs.slide_layouts[6])
add_bg(slide, NAVY)
add_text(slide, "THANK YOU!",
         1, 2.5, 11.3, 1, 38, WHITE, True,
         PP_ALIGN.CENTER)
add_text(slide, "Mutual Fund Analytics – Capstone Project",
         1, 3.6, 11.3, 0.5, 19, WHITE,
         False, PP_ALIGN.CENTER)

# Save presentation
prs.save(OUTPUT)
print("PowerPoint created successfully!")
print("Saved at:", OUTPUT)