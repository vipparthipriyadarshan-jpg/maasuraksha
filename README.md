# MaaSuraksha 🌸
> **Tagline**: *"Every Mother Deserves to Feel Safe."*  
> **Brand Message**: *"Care. Connection. Protection — when it matters most."*

**MaaSuraksha** is a modern, production-ready maternal health and emergency support web application designed to empower pregnant women, first-time mothers, caregivers, and obstetricians with connected care, AI-assisted diagnostic reports, pregnancy timeline tracking, and real-time emergency SOS assistance.

---

## 🌟 Key Features

1. **🆘 Dedicated Emergency SOS System**:
   - 1-click always-accessible SOS button across all layouts.
   - 3-step confirmation prevents accidental triggers.
   - Real-time GPS location capture.
   - Multi-channel simulated alert dispatch to Family Care Circle and Personal Doctor.
   - Live Emergency Status Tracking screen with direct calling to 108/102 national ambulance and secure 4-digit PIN cancellation.

2. **🤖 AI Health Report Analyzer & Vault**:
   - Upload ultrasound scans, blood tests (CBC), and glucose screens (OGTT).
   - Extracts key parameters: Hemoglobin, Platelets, Fasting Glucose, Amniotic Fluid Index (AFI), Fetal Heart Rate (FHR).
   - Classifies health values: 🟢 Normal, 🟡 Needs Attention, 🔴 Contact Doctor.
   - Mandatory medical disclaimer ensuring AI is used for patient awareness and not clinical diagnosis.

3. **🤰 Pregnancy Progress & Week-by-Week Guide**:
   - Complete guides for **Weeks 1 to 40+**.
   - Fetal size fruit/veggie analogies, length & weight growth milestones, maternal bodily changes, and doctor tips.
   - **Baby Kick Counter**: Target 10-kick milestone tracker with confetti celebration and history log.
   - **Labor Contraction Timer**: Tracks contraction duration, frequency, and 5-1-1 labor rule guidance.

4. **📊 Daily Health Check-In & Vitals Charts**:
   - Fast mood logger (😊 Good, 🙂 Okay, 😣 Not well).
   - Interactive trend lines for Blood Pressure (systolic/diastolic), Weight gain curve, and Blood Glucose.

5. **🗓️ Pregnancy Health Timeline**:
   - Chronological vertical timeline connecting every scan, doctor visit, milestone, and symptom record.
   - Export and Print feature for obstetrician consults.

6. **👨‍👩‍👧 Family Care Circle**:
   - Add husbands, mothers, sisters, and trusted emergency contacts.
   - Granular permission matrix for Emergency Alerts, Live GPS sharing, and Appointment reminders.

7. **🩺 Personal Doctor Connection**:
   - Obstetrician profile, direct 1-tap call & WhatsApp hotline.
   - Generates instant **Emergency Medical Summary Packet**.

8. **🏥 Nearby Healthcare Facilities & Map**:
   - Integrated interactive Leaflet GPS map with 24/7 labor wards, NICUs, clinics, and blood banks.
   - Real distance calculation and 1-tap directions.

9. **🔔 Smart Reminders & In-App Notification Center**:
   - Prenatal vitamins (Iron/Calcium), ultrasound scan windows, and booster vaccines.

---

## 🛠️ Technology Stack

- **Frontend**: React 18, Vite, React Router 7, Bootstrap 5, Bootstrap Icons, Lucide React
- **Data Visualization**: Chart.js & React-Chartjs-2
- **Maps**: Leaflet & React-Leaflet
- **Backend & Database**: Supabase (PostgreSQL with 11 custom tables & Row Level Security policies)
- **Local Fallback Engine**: Zero-configuration mode with realistic pre-populated maternal demo data

---

## 🚀 Getting Started

### 1. Installation
```bash
# Clone or navigate to the directory
cd manasuraksha

# Install dependencies
npm install

# Start local development server
npm run dev
```

### 2. (Optional) Supabase Backend Setup
To connect to your live Supabase database:
1. Create a project at [supabase.com](https://supabase.com).
2. Go to the SQL Editor in Supabase and paste the contents of `supabase/schema.sql`.
3. Copy your project URL and anon public key into `.env`:
```env
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your-anon-key-here
```
*(If no Supabase keys are provided, MaaSuraksha automatically runs seamlessly in interactive Demo Mode).*

---

## 👤 Test Personas Switcher
You can instantly switch personas using the dropdown in the app header:
1. **Priya Sharma (Week 28 • Trimester 3)**: First-time mother, ultrasound scans, iron panel, upcoming checkup.
2. **Ananya Deshmukh (Week 14 • Trimester 2)**: Early second trimester profile.
3. **Sunita Mehra (Week 36 • Trimester 3)**: Full-term preparation, weekly checkups.

---

## 📄 License & Medical Disclaimer
MaaSuraksha is built with ❤️ for maternal healthcare. All information and AI summaries are for health tracking and awareness only and do not replace professional medical consultation.
