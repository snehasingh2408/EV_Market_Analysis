# ⚡ Washington State EV Intelligence Study (2025)
![Project Banner](8b8b1df5-b751-4450-bcdc-9c06174ad4c5.png)

## 📌 Executive Summary
This project provides a data-driven analysis of **11,338 Electric Vehicles** in Washington State. By synthesizing raw registration data with electrochemical battery trends, this study identifies key market shifts from early-stage hybrids to high-nickel (NMC 811) long-range battery electric vehicles.

---

## 🛠️ Tech Stack & Methodology
| Core Component | Tooling | Purpose |
| :--- | :--- | :--- |
| **Data Engine** | PostgreSQL (SQL) | Advanced segmentation, range auditing, and manufacturer benchmarking. |
| **Statistical Analysis** | Excel / CSV | Population trend modeling and CAFV eligibility verification. |
| **Technical Writing** | PDF Reports | Deep-dive into NMC 811 chemistry and skateboard chassis packaging. |
| **Visual Design** | Data Visualization | Engineering-focused infographics for stakeholder communication. |

---

## 📊 Market Insights & Architecture Evolution
![EV Distribution](487f5a63-904a-4e60-bfe2-d291074aab92.png)

### 1. The "Certification Lag" Solution
In the 2024-2025 data, many new models appeared with `0` range. I implemented an **audit filter** in SQL to differentiate between technical data gaps and actual vehicle performance, ensuring the "Mean Range" calculation stayed accurate.

### 2. Battery Chemistry Shifts (NMC 811)
Analysis shows a significant performance "spike" post-2017. This correlates with the industrial shift toward **Nickel-rich cathodes**, which maximized energy density (Wh/kg) and allowed for the "Long Range" cluster (250+ miles) observed in the dataset.

### 3. Packaging: Skateboard vs. Hybrid
* **BEVs:** Optimized for dedicated skateboard platforms, allowing for maximum cell integration.
* **PHEVs:** 67.5% of the current market. These face "packaging constraints" as they must house both ICE components and battery packs.

---

## 📂 Repository Breakdown

### [1] SQL Analytics Engine
The `Electric_Vehicle_Population_Analysis.sql` file contains:
* `v_manufacturer_performance`: Ranks brands by engineering efficiency.
* `v_price_segments`: Analyzes the "Luxury vs. Range" value proposition.
* `v_data_audit`: Quantifies the percentage of missing verified range values.

### [2] Technical Reports
* **EV_Market_Study.pdf**: A high-level overview for project managers.
* **Technical_Analysis_Reprt.pdf**: An engineering-focused study on thermal management and chemistry.

---

## 📈 Final Conclusion
While the market is currently "Hybrid-Heavy," the engineering data suggests a massive pivot toward BEVs as infrastructure aligns with new high-density battery architectures.

