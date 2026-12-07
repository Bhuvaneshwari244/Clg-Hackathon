# 🌾 AgriLink – Empowering Farmers Through Technology

### A Smart Agricultural Platform for Better Farming Decisions

![React](https://img.shields.io/badge/React-18-61DAFB?logo=react)
![TypeScript](https://img.shields.io/badge/TypeScript-5.8-3178C6?logo=typescript)
![Vite](https://img.shields.io/badge/Vite-5.4-646CFF?logo=vite)
![Supabase](https://img.shields.io/badge/Supabase-Backend-3ECF8E?logo=supabase)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4-06B6D4?logo=tailwindcss)

**AgriLink** is a smart agricultural platform designed to empower farmers by bringing essential farming information and digital tools into one accessible application.

The platform aims to bridge the gap between traditional farming practices and modern agricultural technology through multilingual support, market intelligence, weather information, crop-health monitoring, AI-assisted disease diagnosis, and farming recommendations.

It focuses on helping farmers make more informed decisions about crop selection, cultivation, market opportunities, and agricultural planning.

🔗 **Live Application:** [AgriLink – Visit Website](https://clg-hackathon-ashen.vercel.app/)

💻 **GitHub Repository:** [Clg-Hackathon](https://github.com/Bhuvaneshwari244/Clg-Hackathon)

---

## 📌 Table of Contents

- Project Overview
- Problem Statement
- Objectives
- Proposed Solution
- Key Features
- Technical Concepts
- System Architecture
- Technology Stack
- Application Workflow
- Project Structure
- Installation and Setup
- Supabase Configuration
- External API Integration
- Advantages
- Current Limitations
- Future Enhancements
- Learning Outcomes
- Conclusion

---

## 🌱 Project Overview

Agriculture plays an important role in India's economy and food security. However, many farmers still face difficulties accessing reliable agricultural information, understanding market prices, monitoring weather conditions, and identifying crop diseases.

Information is often scattered across different platforms, and language barriers make digital agricultural services difficult to access.

AgriLink addresses these challenges by providing a centralized, farmer-friendly digital platform.

The application brings together:

- Agricultural market information.
- Crop knowledge and cultivation guidance.
- Weather updates.
- Crop disease diagnosis.
- Yield prediction.
- Crop calendar and activity tracking.
- Satellite-based crop-health monitoring.
- Smart crop recommendations.
- Farmer community interaction.
- Multilingual and voice-oriented accessibility.

---

## 🎯 Problem Statement

Farmers face several challenges that can affect productivity, income, and long-term sustainability.

### Major Challenges

**1. Information Gap**

Farmers may not have convenient access to updated market prices, weather information, and agricultural guidance.

**2. Language Barriers**

Many agricultural applications provide information primarily in English, making them less accessible to farmers who prefer regional languages.

**3. Crop Disease Identification**

Identifying crop diseases at an early stage can be difficult without appropriate diagnostic support.

**4. Market Price Uncertainty**

Farmers may struggle to compare mandi prices and identify suitable markets for selling their produce.

**5. Limited Agricultural Planning**

Crop selection, seasonal planning, irrigation, and yield estimation require information that may be difficult to obtain from one place.

**6. Technology Accessibility**

Complex interfaces and multiple applications can make digital tools difficult to use.

### Our Solution

AgriLink provides an integrated agricultural information platform that combines market intelligence, crop-health tools, weather information, and farming guidance through a simple interface.

---

## 🎯 Project Objectives

- Improve access to agricultural information.
- Help farmers understand market price trends.
- Provide convenient access to weather information.
- Support early identification of crop diseases.
- Assist with crop planning and yield estimation.
- Monitor crop-growing conditions using climate information.
- Recommend crops based on agricultural conditions.
- Encourage knowledge sharing among farmers.
- Improve accessibility through multilingual support.

---

## ✨ Key Features

### 1. 📊 Live Mandi Rates

The Mandi Rates module helps farmers explore agricultural commodity prices across markets.

**Key capabilities:**

- Market price information.
- Commodity-based exploration.
- Market comparison.
- Price trend awareness.
- Agricultural market data integration.

**Technical concepts:**

- API integration
- Data retrieval
- JSON parsing
- Commodity filtering
- Market information visualization

The project documentation describes integration with government agricultural market data sources, including data.gov.in and e-NAM-related data.

### 2. 📚 Crop Library

The Crop Library provides agricultural information to help farmers understand different crops and their cultivation requirements.

**Key capabilities:**

- Crop information.
- Seasonal guidance.
- Soil-related information.
- Pest and disease awareness.
- Crop cultivation knowledge.

**Technical concepts:**

- Structured agricultural data
- Search and filtering
- Information categorization
- User-friendly content presentation

### 3. 🌤️ Weather Information

The Weather module provides weather-related information to support agricultural planning.

**Key capabilities:**

- Location-based weather information.
- Temperature monitoring.
- Rainfall information.
- Weather forecasts.
- Weather-based farming awareness.

**Technical concepts:**

- Weather API integration
- Geolocation
- Asynchronous data fetching
- API response handling

### 4. 🔬 AI Crop Disease Diagnosis

The Crop Disease Diagnosis module is designed to help farmers identify possible crop diseases using images.

**Key capabilities:**

- Crop image upload.
- Image-based diagnosis workflow.
- Disease information.
- Treatment and management guidance.

**Technical concepts:**

- Image upload handling
- Image-based analysis
- Backend function integration
- Diagnostic result presentation

The repository documents a Supabase Edge Function named `diagnose-crop` for this workflow.

### 5. 📈 Yield Prediction

The Yield Prediction module supports agricultural planning by estimating potential crop yield.

**Key capabilities:**

- Yield prediction workflow.
- Weather data integration.
- Agricultural condition analysis.
- Farming suggestions.

**Technical concepts:**

- Predictive analytics
- Weather data processing
- Input-based estimation
- Machine learning concepts

### 6. 📅 Crop Calendar

The Crop Calendar helps farmers organize crop activities according to cultivation stages and seasonal requirements.

**Key capabilities:**

- Crop-stage roadmap.
- Seasonal activity planning.
- Activity tracking.
- Progress monitoring.

**Technical concepts:**

- Date-based planning
- State management
- Structured tracking data
- Interactive user interfaces

### 7. 🛰️ Satellite Crop Health Monitoring

The Crop Health Monitor uses NASA POWER climate data to assess whether environmental conditions are suitable for crop growth.

**Key capabilities:**

- Location-based climate data retrieval.
- Temperature analysis.
- Rainfall analysis.
- Humidity analysis.
- Crop-growing condition assessment.
- Vegetation-potential estimation.

**Data source:** NASA POWER API.

**Parameters documented:**

| Parameter | Description |
|---|---|
| T2M | Temperature at 2 metres |
| PRECTOTCORR | Corrected precipitation |
| RH2M | Relative humidity at 2 metres |

The documented implementation analyzes a 30-day climate-data window.

**Important technical distinction:** The current documented implementation estimates vegetation potential using climate conditions. It does not directly retrieve actual satellite imagery or measured NDVI values. Real satellite-derived NDVI is described as a possible enhancement through Sentinel Hub.

### 8. 💡 Smart Crop Recommendations

The recommendation module aims to help farmers identify crops that may be suitable for their agricultural conditions.

**Key considerations:**

- Soil conditions.
- Geographic location.
- Seasonal requirements.
- Environmental conditions.

**Technical concepts:**

- Rule-based recommendations
- Condition-based filtering
- Agricultural knowledge representation
- Decision-support systems

### 9. 👥 Farmer Community

The Community module is intended to support interaction and knowledge sharing among farmers.

**Key capabilities:**

- Farmer discussions.
- Questions and answers.
- Agricultural knowledge sharing.
- Regional-language accessibility.

### 10. 🗣️ Multilingual and Voice Accessibility

AgriLink aims to make agricultural information easier to access for farmers with different language preferences.

**Key capabilities described in the project presentation:**

- Multilingual interface concept.
- Voice-oriented interaction.
- Speech recognition support.
- Farmer-friendly navigation.

---

## 🧠 Important Technical Concepts

### 1. API Integration

An API (Application Programming Interface) allows one application to communicate with another service.

AgriLink uses external data services to retrieve information such as weather and climate conditions.

Example:

```typescript
const response = await fetch(apiUrl);
const data = await response.json();
```

### 2. Geolocation

Geolocation helps applications identify a user's approximate geographical position when permission is granted.

It can be used to retrieve location-specific weather and agricultural information.

### 3. Satellite and Climate Data Analysis

Climate data can help evaluate whether environmental conditions are suitable for crop growth.

The application uses temperature, rainfall, and humidity information to estimate crop-growing potential.

### 4. NDVI – Normalized Difference Vegetation Index

NDVI is a vegetation index calculated using red and near-infrared reflectance.

\[
NDVI = \frac{NIR - Red}{NIR + Red}
\]

It is commonly used in remote sensing to assess vegetation characteristics.

The current crop-health documentation distinguishes between climate-based vegetation estimation and actual satellite-derived NDVI.

### 5. Supabase Backend

Supabase provides backend services such as:

- PostgreSQL database.
- Authentication capabilities.
- Database access.
- Edge Functions.
- Backend integrations.

The project documents Supabase integration for agricultural data and application workflows.

---

## 🏗️ System Architecture

AgriLink follows a modular frontend and backend architecture.

```text
             FARMER / USER
                   |
                   v
          REACT WEB APPLICATION
                   |
        +----------+-----------+
        |          |           |
        v          v           v
    MARKET       CROP        WEATHER
    MODULE       MODULE       MODULE
        |          |           |
        +----------+-----------+
                   |
                   v
          AGRICULTURAL SERVICES
                   |
       +-----------+------------+
       |           |            |
       v           v            v
    GOVT APIs   NASA POWER   SUPABASE
    / e-NAM       API        BACKEND
       |           |            |
       +-----------+------------+
                   |
                   v
          DATA PROCESSING
                   |
                   v
          FARMER DASHBOARD
```

### Architecture Components

| Component | Responsibility |
|---|---|
| React Frontend | Displays application modules and user interactions |
| TypeScript | Provides static type checking |
| Supabase | Backend and database integration |
| Edge Functions | Handles backend agricultural workflows |
| NASA POWER API | Provides climate information |
| Government Market Data | Supports agricultural market information |
| Application State | Manages interactive application data |

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| React 18 | Component-based frontend development |
| TypeScript 5.8 | Type-safe application development |
| Vite 5.4 | Development server and build tooling |
| Tailwind CSS 3.4 | Utility-first styling |
| shadcn/ui | Reusable UI components |
| Radix UI | Accessible interface primitives |
| Supabase | Database and backend services |
| NASA POWER API | Climate and environmental data |
| React Query | Server-state and asynchronous data management |
| React Router DOM | Client-side routing |
| Recharts | Data visualization |
| Framer Motion | UI animations |
| React Hook Form | Form management |
| Zod | Schema validation |
| Lucide React | Icons |
| Vitest | Testing framework |
| ESLint | Code quality and linting |

---

## 🔄 Application Workflow

The general application workflow can be understood through these stages:

**Step 1 – User Interaction**

The farmer accesses AgriLink through the web application.

**Step 2 – Feature Selection**

The user selects a module such as Mandi Rates, Weather, Crop Library, or Crop Health Monitor.

**Step 3 – Data Collection**

The application collects the required information, such as crop details, location, or uploaded images.

**Step 4 – Data Retrieval**

The application retrieves relevant information from external APIs or backend services.

**Step 5 – Processing and Analysis**

The received information is processed to generate market insights, climate assessments, or diagnostic results.

**Step 6 – Result Presentation**

The application presents the information through dashboards, charts, recommendations, and interactive components.

---

## 📁 Project Structure

The repository contains the following major directories and configuration files:

```text
Clg-Hackathon/
│
├── public/                         # Static assets
│
├── src/                            # Main application source code
│
├── supabase/                       # Supabase backend resources
│   ├── migrations/                 # Database schema migrations
│   └── functions/                  # Edge Functions
│
├── COPY_PASTE_SETUP.md             # Setup instructions
├── CROP_HEALTH_INTEGRATION.md      # Crop health integration guide
├── FIXES_SUMMARY.md                # Code quality fixes
├── MANUAL_SUPABASE_SETUP.md        # Manual backend setup
├── NO_CROPS_EXAMPLES.md            # Crop detection examples
├── PRESENTATION_CONTENT.md         # Project presentation material
├── PPT_SHORT.md                    # Short presentation content
├── SUPABASE_SETUP_GUIDE.md         # Supabase configuration guide
├── TRANSLATION_FIX_NEEDED.md       # Translation-related notes
│
├── package.json                    # Project dependencies and scripts
├── package-lock.json               # Dependency lock file
├── vite.config.ts                  # Vite configuration
├── tsconfig.json                   # TypeScript configuration
├── tailwind.config.ts              # Tailwind CSS configuration
├── eslint.config.js                # ESLint configuration
├── vitest.config.ts                # Testing configuration
│
└── README.md                       # Project documentation
```

---

## ⚙️ Installation and Setup

Follow these steps to run AgriLink locally.

### Prerequisites

Install the following:

- Node.js
- npm
- Git
- A Supabase account (for backend-connected features)

### Step 1 – Clone the Repository

```bash
git clone https://github.com/Bhuvaneshwari244/Clg-Hackathon.git
```

### Step 2 – Navigate to the Project

```bash
cd Clg-Hackathon
```

### Step 3 – Install Dependencies

```bash
npm install
```

### Step 4 – Configure Environment Variables

Create a `.env` file in the project root.

Add the Supabase project configuration required by the application:

```env
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

Use your own Supabase project credentials. Never commit private keys or service-role secrets to GitHub.

### Step 5 – Start the Development Server

```bash
npm run dev
```

### Step 6 – Open the Application

Visit:

```text
http://localhost:8080
```

Use the development-server URL printed in your terminal if Vite selects a different port.

---

## 🗄️ Supabase Configuration

Supabase is used to support backend functionality.

The repository documents the following database tables:

- `profiles`
- `crop_health_logs`
- `diagnosis_logs`

### Documented Edge Functions

| Function | Responsibility |
|---|---|
| `get-satellite-ndvi` | Satellite vegetation-data workflow |
| `diagnose-crop` | Crop diagnosis workflow |
| `fetch-mandi-rates` | Agricultural market-rate retrieval |

### Setup Overview

1. Create a Supabase project.
2. Configure the frontend environment variables.
3. Open the Supabase SQL Editor.
4. Apply the migration from `supabase/migrations/20260329_initial_schema.sql`.
5. Deploy the required Edge Functions.
6. Verify database tables and function deployment.
7. Restart the frontend development server.
8. Test the backend-connected modules.

Refer to `MANUAL_SUPABASE_SETUP.md` and `SUPABASE_SETUP_GUIDE.md` for detailed instructions.

---

## 🌐 External Data Sources

| Data Source | Purpose |
|---|---|
| NASA POWER API | Temperature, rainfall, and humidity information |
| data.gov.in | Government agricultural data integration |
| e-NAM-related data | Agricultural market information |
| Weather services | Location-based weather information |

External service availability, credentials, and deployment configuration may affect individual features.

---

## 🌟 Advantages of AgriLink

- **Centralized Information:** Brings multiple agricultural tools into one platform.
- **Farmer-Friendly Interface:** Designed to simplify access to agricultural information.
- **Market Awareness:** Helps farmers explore commodity prices.
- **Climate Awareness:** Uses environmental information to support crop decisions.
- **Crop Health Support:** Provides a workflow for crop diagnosis and monitoring.
- **Agricultural Planning:** Supports crop calendars and yield estimation.
- **Accessibility:** Emphasizes multilingual and voice-oriented interaction.
- **Technology Integration:** Combines frontend development, APIs, and backend services.

---

## ⚠️ Current Limitations and Considerations

- Climate-based crop-health estimation is not equivalent to direct satellite-image analysis.
- Actual satellite-derived NDVI requires an appropriate satellite imagery integration.
- External API availability and data freshness depend on the respective providers.
- Some backend-connected features require Supabase configuration and deployed Edge Functions.
- Disease diagnosis and yield prediction should be validated with reliable agricultural data before being used for real farming decisions.
- The project's proposed impact figures are goals from presentation material, not independently verified outcomes.

---

## 🚀 Future Enhancements

Potential improvements include:

- Integrating actual Sentinel satellite imagery and measured NDVI.
- Expanding crop disease recognition with validated machine learning models.
- Improving yield prediction using historical agricultural datasets.
- Adding more regional languages and voice-based assistance.
- Enhancing offline support for low-connectivity regions.
- Expanding government market-data coverage.
- Adding personalized crop recommendations.
- Improving farmer community and knowledge-sharing features.
- Providing more detailed crop calendars and notifications.
- Strengthening data validation and application testing.

---

## 🎓 Learning Outcomes

This project provides practical experience in:

- Building modern frontend applications using React and TypeScript.
- Developing responsive interfaces with Tailwind CSS.
- Integrating external APIs.
- Working with Supabase databases and Edge Functions.
- Retrieving and processing climate data.
- Understanding satellite-based agricultural monitoring.
- Applying NDVI and remote-sensing concepts.
- Designing image-upload and crop-diagnosis workflows.
- Managing application state and asynchronous data.
- Using reusable UI components.
- Building technology solutions for real-world agricultural challenges.

---

## 🏁 Conclusion

AgriLink demonstrates how modern web technologies and agricultural data services can be combined to address practical challenges faced by farmers.

By bringing together market information, weather updates, crop-health monitoring, disease diagnosis, yield prediction, and agricultural guidance, the platform aims to make digital farming tools more accessible and useful.

The project represents an effort to connect traditional agricultural knowledge with modern technology and support more informed farming decisions.

**AgriLink – Empowering Farmers Through Technology.** 🌾

---

⭐ If you find this project useful, consider giving the repository a star!
