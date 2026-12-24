# 01. Data in Data Science: Main Sources and Types

Structured study notes and worked exercises covering **Data Sources, Collection Methods, Sampling, Data Types, Measurement Scales, and Tidy Data Principles** for **Data Preprocessing and Visualization** (*Data Science & Computational Engineering*).

---

## 1. From Research Question to Data

Every data science workflow starts with a clear **research question**, not with whatever dataset happens to be on hand.

1. **The Question:** What do we want to know? *(e.g., "Do weekly study hours affect exam grades?")*
2. **The Variables:** What must be measured for each observation?
   * **Independent Variable:** The presumed predictor or cause *(study hours)*.
   * **Dependent Variable:** The outcome being explained *(exam grade)*.
   * **Extraneous (Confounding) Variables:** Other factors that could influence the outcome *(part-time job, commute time, prior background)*.
3. **The Source:** Do these data already exist? **Yes -> Secondary data.** **No -> Primary data.**
4. **The Method:** How are the data collected? *(questionnaire, interview, observation, experiment)*

---

## 2. Primary vs. Secondary Data

| Term | Definition |
| :--- | :--- |
| **Collection Method** | The structured procedure used to gather data that answers the research question |
| **Data Source** | The person, institution, or system that provides the data |
| **Primary Data** | Data collected firsthand by the researcher specifically for the current study |
| **Secondary Data** | Data collected earlier by someone else for a different purpose |

> **Key Principle:** The same dataset can be primary for one researcher and secondary for another. Always ask **who** collected it, **when**, and **why**.

### Common Data Sources

* **Primary Sources:** Surveys/questionnaires, interviews, focus groups, field observation, controlled experiments, custom-installed sensors, and laboratory measurements.
* **Secondary Sources:**
  * *Institutional & Official:* National statistical offices, central banks, Eurostat, World Bank, IMF, and administrative registers.
  * *Open Data Portals:* Government open data portals (economy, health, education, environment) and platforms like Kaggle or UCI ML Repository.
  * *Digital Systems:* Web/app activity logs, e-commerce transactions, and IoT/sensor streams.
  * *APIs & Archives:* Social media APIs, online platforms, published reports, and business records.

### How to Decide: Primary vs. Secondary

| Aspect | Primary Data | Secondary Data |
| :--- | :--- | :--- |
| **Collector** | The researcher / team, now | Someone else, earlier |
| **Cost & Time** | High | Low |
| **Fit with Question** | Exact—measures precisely what you need | Partial—you work with what already exists |
| **Volume** | Limited (tens to hundreds of cases) | Large (thousands to millions of cases) |
| **Data Cleaning** | Essential | Equally essential—never trust "ready-made" data blindly |

**Rule of Thumb:** Check secondary data first. Collect primary data only when existing datasets cannot answer your research question.

### Advantages & Limitations

* **Secondary Data:**
  * *Advantages:* Saves time and budget; often covers long historical spans revealing trends; usually produced by professional institutions with strong exploratory value.
  * *Limitations:* Not tailored to your exact question; may be outdated; may lack key indicators or reflect changing definitions over time *(e.g., how unemployment is defined)*; no direct control over collection quality. Always read the **variable dictionary** and **methodological note** alongside the file.
* **Primary Data:**
  * *Advantages:* Measures the exact variables required; full transparency over collection and answer formats; completely up to date and unique.
  * *Limitations:* Time-consuming and costly (design, piloting, administration, entry); prone to researcher error, sampling error, and **non-response bias** *(non-respondents typically differ systematically from respondents)*; small samples limit generalization.

### Five Questions Before Downloading Any Dataset

1. **Who collected it and when?** *(Outdated data cannot answer current questions.)*
2. **What exactly does each variable measure?** *(Without a data dictionary, column names have no reliable meaning.)*
3. **How many rows and columns does it have?** *(Too few rows cannot support comparative analysis.)*
4. **How many values are missing?** *(High percentages of `NA` in a core variable change the entire workflow.)*
5. **Am I allowed to use it?** *(Verify license terms and citation requirements.)*

*If you cannot answer the first two questions, look for a different dataset.*

---

## 3. Primary Data Collection Methods

| Method | Best Used For | Main Limitation |
| :--- | :--- | :--- |
| **Observation** | Actual behavior (what truly happens, not what people report) | Time-intensive, hard to scale, observer bias/effect, unstructured output |
| **Interview** | Perceptions, opinions, and the "why" behind behaviors | Few cases, low comparability, refusal/response-rate bias |
| **Questionnaire** | Standardized questions across many respondents at once | Captures what people *say*, not necessarily what they *do* |
| **Experiment** | Establishing cause-and-effect relationships | Artificial setting, high cost, ethical constraints |

### Interview Types
* **Structured:** Fixed questions in a fixed order *(descriptive studies, cross-case comparisons)*.
* **Semi-structured:** Fixed topics with flexible follow-up questions *(explanatory studies)*.
* **Unstructured:** Open conversation on a broad theme *(exploratory studies, new ideas)*.
* **Focus Group:** 6–10 participants guided by a moderator *(testing reactions to a product or concept)*.

### Questionnaire Design & Common Mistakes
Every question in a questionnaire becomes **one column** in the dataset—designing the form is designing the data table. Questionnaires can be **self-administered** *(online forms, paper handouts)* or **interviewer-administered** *(phone, face-to-face)*. Always run a **pilot test with 5–10 people** before full launch.

| Weak Question | Improved Version | Issue Fixed |
| :--- | :--- | :--- |
| *"Do you agree that city public transport is bad and expensive?"* | Two separate neutral rating questions (one for quality, one for price) | Double-barreled and leading wording |
| *"How often do you study?"* | *"How many hours did you study last week?"* | Subjective wording ("often" varies per person) |
| *"What is your income?"* | Predefined brackets + *"Prefer not to answer"* | Sensitive question causing excessive `NA`s |

**Design Mistakes That Corrupt Data From Day One:**
* Using free-text boxes instead of dropdowns *(produces `"Female"`, `"female"`, `"F"`, `"f"` as four separate categories)*.
* Omitting *"Don't know"* or *"Not applicable"* options.
* Using unlabeled numeric rating scales *(what does 3 out of 5 mean?)*.
* Making sensitive questions mandatory *(causes dropouts or false answers)*.
* Creating overly long questionnaires *(data quality drops sharply at the end)*.
* Skipping pilot testing or omitting timestamps and unique IDs *(prevents joining tables later)*.

---

## 4. Population and Sample

| Term | Meaning | Concrete Example |
| :--- | :--- | :--- |
| **Population** | Complete group of interest | All first-year undergraduate students at a university |
| **Sampling Frame** | Operational list from which the sample is drawn | The university's official enrollment register |
| **Sample** | Subset of units actually measured | The 150 students who complete the questionnaire |
| **Statistical Unit** | A single observation (one row in the table) | One individual student |

*If the sampling frame is incomplete, no statistical method can fully repair the conclusions.*

### Why Sample & How Large Should It Be?
Sampling is used for **lower cost**, **greater speed**, **practical availability of units**, and often **higher data accuracy** (more careful collection per case).

* **Diminishing Returns:** Increasing a sample from 100 to 400 yields a large drop in sampling error; increasing from 1,000 to 1,300 yields very little extra precision.
* **The "Rule of 30":** For sample sizes $n \ge 30$, the distribution of the sample mean approximates a normal distribution.
* **Key Drivers of Sample Size:** Variability of the phenomenon, desired precision and confidence level, planned subgroup analyses (each subgroup needs enough cases), and population size (minor impact when the population is large).
* **Bias vs. Size:** A larger sample never fixes a biased sampling method *(5,000 responses collected exclusively on social media still only represent active users of that platform)*.

---

## 5. Types of Data & Scales of Measurement

Any dataset can be classified simultaneously across **three dimensions**:

1. **By Content:**
   * **Quantitative (Numerical):**
     * *Discrete:* Counted, separate values *(number of siblings, courses taken, library visits — half a unit does not make sense)*.
     * *Continuous:* Measured values on a continuum *(height in cm, weight in kg, sleep hours, temperature — fractions make sense)*.
     * *In R:* Both are typically stored as `numeric` (`int` or `dbl`), though their summaries and histograms are interpreted differently.
   * **Qualitative (Categorical):**
     * *Nominal:* Unordered categories *(gender, city of birth, mode of transport)*.
     * *Ordinal:* Categories with a meaningful rank order *(education level, 1–5 satisfaction, income brackets)*.
     * *In R:* Stored as `factor` (for ordinal variables, level order must be explicitly defined, otherwise R sorts alphabetically). Note that **Likert scales (1–5)** are ordered labels, not necessarily equal-interval quantities, so their arithmetic mean must be interpreted cautiously.

2. **By File Structure:**

| Structure | Characteristics | Common Formats | Preprocessing Effort |
| :--- | :--- | :--- | :---: |
| **Structured** | Fixed rows and columns (tabular) | CSV, Excel, relational databases | Low |
| **Semi-structured** | Tags or nested hierarchy, non-tabular | JSON, XML, HTML, log files | Medium |
| **Unstructured** | No predefined schema | Free text, images, video, audio | High |

3. **By Context:**
   * **Textual:** Comments, open responses, articles *(must be tokenized, standardized, and encoded before modeling)*.
   * **Temporal:** Time-indexed observations *(row order matters; exhibits trend and seasonality)*.
   * **Geospatial:** Coordinates, districts, or regions *(joined with geographic boundaries for map plotting)*.

### Scales of Measurement

| Scale | Mathematical Operations Allowed | Examples |
| :--- | :--- | :--- |
| **Nominal** | Distinguish categories (`=`, `!=`) | Gender, city, transport mode |
| **Ordinal** | Distinguish + rank order (`<`, `>`) | Likert 1–5, education level |
| **Interval** | Order + equal intervals, **no true zero** | Temperature (°C), calendar year |
| **Ratio** | All operations + **true absolute zero** | Height, age, weight, salary |

> **Intuition Check:** 30°C is *not* twice as hot as 15°C because 0°C does not mean the complete absence of heat (Interval). However, 30 years old *is* twice as old as 15 years old because age has an absolute zero (Ratio).

### Mapping Variable Type to Charts & Statistics

| Variable Type | Appropriate Charts | Appropriate Statistics |
| :--- | :--- | :--- |
| **Nominal Categorical** | Bar chart, pie chart | Frequencies, proportions, mode |
| **Ordinal Categorical** | Ordered bar chart, mosaic plot | Frequencies, mode, median, quartiles |
| **Numerical** | Histogram, boxplot, scatter plot | Mean, standard deviation, correlation |
| **Temporal** | Line chart | Trend, seasonality |
| **Geospatial** | Map, choropleth | Spatial grouping and aggregation |

### Data Science Workflow, Tidy Data & R Variable Types (`tidyverse`)

In modern R workflows (*R for Data Science*, Wickham & Grolemund), rectangular data moves through a consistent cycle surrounded by **Programming**:

**Import -> Tidy -> [ Transform <-> Visualize <-> Model ] -> Communicate**

For tabular data to work smoothly across `dplyr`, `tidyr`, and `ggplot2`, it should follow the **three rules of Tidy Data**:
1. Each **variable** must have its own column.
2. Each **observation** must have its own row.
3. Each **value** must have its own cell.

When inspecting a tibble in R, each column displays one of **seven standard data type abbreviations**:

| Abbreviation | Full Type | Description | Statistical Counterpart |
| :---: | :--- | :--- | :--- |
| `int` | Integer | Whole numbers | Quantitative discrete |
| `dbl` | Double | Real numbers (with decimals) | Quantitative continuous |
| `chr` | Character | Text vectors / strings | Uncoded text or identifiers |
| `fctr` | Factor | Categorical variables with fixed levels | Qualitative (nominal or ordinal) |
| `lgl` | Logical | Boolean values (`TRUE` or `FALSE`) | Binary / indicator variables |
| `date` | Date | Calendar dates (`YYYY-MM-DD`) | Temporal (interval) |
| `dttm` | Date-time | Date combined with timestamp | Temporal (interval / continuous) |

---

## 6. Solved Exercises

### Exercise 1: Primary or Secondary?
**Prompt:** *A student wants to analyze the trend in youth unemployment in a country over the last 10 years. Decide the type of source, name a concrete source, and justify it using three criteria: time, cost, and reliability.*

**Solution:**
* **Type of Source:** **Secondary data**.
* **Concrete Source:** Official national statistical agency labor force surveys, **Eurostat**, **World Bank**, or **ILOSTAT** databases.
* **Justification:**
  1. **Time:** A 10-year historical trend cannot be collected firsthand today; official longitudinal records are immediately available.
  2. **Cost:** Accessing published international or national open statistical databases is free, whereas running a nationwide multi-year household survey would be prohibitively expensive.
  3. **Reliability:** Official statistical agencies follow standardized International Labour Organization (ILO) definitions and use large, nationally representative samples with published methodological documentation.

---

### Exercise 2: Classify Four Data Sources
**Prompt:** *For each source, identify whether it is primary or secondary, quantitative or qualitative, and its scale of measurement.*

| Source | Primary / Secondary | Quantitative / Qualitative | Scale of Measurement |
| :--- | :---: | :---: | :--- |
| **(a) National statistical records of average wages** | Secondary | Quantitative (continuous) | **Ratio** *(zero wage = absence of earnings; ratios are meaningful)* |
| **(b) Researcher-run survey of 150 citizens** | Primary | Mixed (Quantitative & Qualitative depending on questions) | **Nominal / Ordinal / Ratio** *(e.g., gender = nominal, satisfaction = ordinal, age = ratio)* |
| **(c) Annual report of a central bank** | Secondary *(published summary)* | Primarily Quantitative *(with qualitative narrative commentary)* | **Ratio / Interval** *(for financial indicators, rates, and time indices)* |
| **(d) In-depth interviews with 10 entrepreneurs** | Primary | Qualitative *(unstructured textual data)* | **Nominal** *(thematic categories once coded; no inherent numerical scale)* |

---

### Exercise 3: Rewrite Weak Questionnaire Items
**Prompt:** *Identify what is wrong with each question, rewrite it, and state how the new answer would be coded.*

1. **"Are you satisfied with the services and the prices of your bank?"**
   * **What is wrong:** Double-barreled question (combines two distinct concepts—service quality and pricing—into a single answer).
   * **Rewritten:** Split into two items:
     * *"How satisfied are you with the quality of services at your bank?"*
     * *"How satisfied are you with the fees and prices charged by your bank?"*
     * Scale for both: `1 = Very dissatisfied`, `2 = Dissatisfied`, `3 = Neutral`, `4 = Satisfied`, `5 = Very satisfied`, plus `Not applicable`.
   * **Coding:** Two separate **ordinal factor** columns (`1` to `5`, with `NA` for not applicable).

2. **"How often do you use public transport?"**
   * **What is wrong:** Vague, subjective frequency—*"often"* means daily to one respondent and twice a week to another.
   * **Rewritten:** *"During the past 7 days, on how many days did you use public transport?"*
   * **Coding:** Single **discrete numerical (ratio)** column storing an integer from `0` to `7`.

3. **"Do you think students today study enough?"**
   * **What is wrong:** Leading and ambiguous—*"enough"* has no shared definition and nudges respondents toward a judgmental yes/no answer.
   * **Rewritten:** *"In your opinion, how many hours per week should a full-time university student spend studying independently outside class?"* *(Alternatively, use a neutral 5-point labeled agreement scale tied to a concrete benchmark.)*
   * **Coding:** **Continuous/discrete numerical (ratio)** column in hours per week (or an **ordinal factor** `1`–`5` if using a Likert statement).

---

### Exercise 4: Identifying Variables
**Prompt:** *Research question: "Does the level of education affect people's monthly income?" Identify the dependent and independent variables, their types and scales of measurement, and one possible extraneous variable.*

**Solution:**
* **Independent Variable:** **Level of education** — *Qualitative (categorical)*, **Ordinal** scale *(e.g., Primary < High School < Bachelor's < Master's < PhD)*.
* **Dependent Variable:** **Monthly income** — *Quantitative (continuous)*, **Ratio** scale *(if recorded as an exact monetary amount; if recorded in predefined salary brackets, it becomes Qualitative Ordinal)*.
* **Possible Extraneous (Confounding) Variable:** **Years of work experience**, **industry/sector**, or **weekly hours worked** — all of which can significantly raise monthly income independently of formal education level.

---

### Exercise 5: Designing a Sample
**Prompt:** *For a study on the use of public transport in a metropolitan city, define the population and sampling frame, choose and justify a sampling technique, propose a sample size, and identify one risk of bias.*

**Solution:**
* **Population:** All residents (and regular commuters) living in the metropolitan area aged 15 and older.
* **Sampling Frame:** The municipal register of city districts and neighborhoods (paired with official population distribution data by area and age group).
* **Sampling Technique & Justification:** **Stratified random sampling** (stratified by district—city center vs. suburban areas—and age group). Because transit frequency, commute distances, and car ownership vary sharply across neighborhoods, stratification guarantees proportional representation of every area.
* **Proposed Sample Size:** **400 respondents** ($n = 400$). This size provides a strong balance between precision (roughly a 5% margin of error at 95% confidence) and practical cost, while keeping key subgroups above $n \ge 30$ for comparative analysis.
* **Main Risk of Bias:** **Selection / coverage bias** — for example, administering the survey only at bus stops would exclude residents who never use public transport, while sharing an online form only on social media would underrepresent older residents.

---

## 7. Practical R / RStudio Examples

Runnable R illustrations covering tidy tibbles, all seven `tidyverse` variable types, nominal vs. ordinal factors, messy questionnaire inputs, random sampling, and variable-appropriate `ggplot2` charts are available in [`examples.R`](./examples.R).
