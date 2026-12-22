# 01. Data in Data Science: Main Sources and Types

Structured study notes and worked exercises covering **Data Sources, Collection Methods, Sampling, Data Types, and Measurement Scales** for **Data Preprocessing and Visualization** (*Data Science & Computational Engineering*).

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
| *"What is your income?"* | Predefined
