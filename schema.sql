-- =========================================================
-- MaaSuraksha - Complete Database Schema & RLS Policies
-- Startup Tagline: "Every Mother Deserves to Feel Safe."
-- =========================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. PROFILES TABLE
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    full_name TEXT NOT NULL,
    avatar_url TEXT,
    phone TEXT,
    date_of_birth DATE,
    address TEXT,
    city TEXT,
    emergency_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. PREGNANCY PROFILES TABLE
CREATE TABLE IF NOT EXISTS public.pregnancy_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    pregnancy_start_date DATE NOT NULL,
    expected_delivery_date DATE NOT NULL,
    current_week INTEGER DEFAULT 1,
    pregnancy_number INTEGER DEFAULT 1, -- 1st, 2nd, etc.
    blood_group TEXT,
    health_conditions TEXT[],
    allergies TEXT[],
    preferred_hospital TEXT,
    preferred_hospital_phone TEXT,
    emergency_pin TEXT DEFAULT '1234',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id)
);

-- 3. HEALTH RECORDS TABLE
CREATE TABLE IF NOT EXISTS public.health_records (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    record_type TEXT NOT NULL, -- 'weight', 'blood_pressure', 'blood_sugar', 'temperature', 'baby_kicks', 'sleep', 'water'
    value NUMERIC NOT NULL,
    secondary_value NUMERIC, -- e.g. Diastolic for BP
    unit TEXT NOT NULL, -- 'kg', 'mmHg', 'mg/dL', '°F', 'kicks/hr', 'hours', 'ml'
    notes TEXT,
    recorded_at TIMESTAMPTZ DEFAULT NOW(),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. SYMPTOM LOGS TABLE
CREATE TABLE IF NOT EXISTS public.symptom_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    overall_feeling TEXT NOT NULL, -- 'good', 'okay', 'not_well'
    symptoms TEXT[] DEFAULT '{}', -- e.g. ['Severe pain', 'Bleeding', 'Nausea']
    severity TEXT NOT NULL DEFAULT 'mild', -- 'mild', 'moderate', 'severe'
    notes TEXT,
    logged_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. MEDICAL REPORTS TABLE
CREATE TABLE IF NOT EXISTS public.medical_reports (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    report_type TEXT NOT NULL, -- 'blood_test', 'ultrasound_scan', 'prescription', 'urine_test', 'genetic_screen', 'other'
    file_path TEXT,
    file_name TEXT,
    file_size_bytes BIGINT,
    hospital_or_doctor TEXT,
    report_date DATE NOT NULL,
    notes TEXT,
    extracted_parameters JSONB DEFAULT '[]'::jsonb,
    ai_status TEXT DEFAULT 'normal', -- 'normal', 'needs_attention', 'doctor_review'
    analysis_summary TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 6. APPOINTMENTS TABLE
CREATE TABLE IF NOT EXISTS public.appointments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    doctor_name TEXT NOT NULL,
    specialization TEXT DEFAULT 'Obstetrician & Gynecologist',
    hospital_name TEXT NOT NULL,
    appointment_date TIMESTAMPTZ NOT NULL,
    appointment_type TEXT DEFAULT 'Regular Checkup', -- 'Regular Checkup', 'Anomaly Scan', 'Blood Test', 'Vaccination', 'Emergency'
    notes TEXT,
    status TEXT DEFAULT 'upcoming', -- 'upcoming', 'completed', 'cancelled'
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 7. REMINDERS TABLE
CREATE TABLE IF NOT EXISTS public.reminders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    description TEXT,
    reminder_date TIMESTAMPTZ NOT NULL,
    reminder_type TEXT NOT NULL, -- 'medication', 'checkup', 'scan', 'vaccination', 'milestone', 'hydration'
    status TEXT DEFAULT 'pending', -- 'pending', 'completed', 'dismissed'
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 8. EMERGENCY CONTACTS (CARE CIRCLE) TABLE
CREATE TABLE IF NOT EXISTS public.emergency_contacts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    relationship TEXT NOT NULL, -- 'Husband', 'Mother', 'Father', 'Sister', 'Brother', 'Friend', 'Guardian'
    phone TEXT NOT NULL,
    email TEXT,
    is_primary BOOLEAN DEFAULT FALSE,
    receives_emergency_alerts BOOLEAN DEFAULT TRUE,
    receives_location BOOLEAN DEFAULT TRUE,
    receives_appointments BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 9. PERSONAL DOCTORS TABLE
CREATE TABLE IF NOT EXISTS public.personal_doctors (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    doctor_name TEXT NOT NULL,
    specialization TEXT NOT NULL DEFAULT 'Obstetrician & Gynecologist',
    hospital_name TEXT NOT NULL,
    phone TEXT NOT NULL,
    email TEXT,
    availability_notes TEXT,
    receives_emergency_alerts BOOLEAN DEFAULT TRUE,
    receives_health_summary BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 10. EMERGENCY ALERTS TABLE (SOS)
CREATE TABLE IF NOT EXISTS public.emergency_alerts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    emergency_type TEXT NOT NULL, -- 'Severe Pain', 'Heavy Bleeding', 'Labour Contractions', 'Reduced Movement', 'Difficulty Breathing', 'Accident', 'Severe Dizziness', 'Other'
    description TEXT,
    latitude NUMERIC(10, 7),
    longitude NUMERIC(10, 7),
    address_snippet TEXT,
    status TEXT DEFAULT 'active', -- 'active', 'notified_contacts', 'help_en_route', 'resolved', 'cancelled'
    contacts_notified_count INTEGER DEFAULT 0,
    doctor_notified BOOLEAN DEFAULT FALSE,
    resolved_at TIMESTAMPTZ,
    resolution_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 11. NOTIFICATIONS TABLE
CREATE TABLE IF NOT EXISTS public.notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    message TEXT NOT NULL,
    type TEXT NOT NULL DEFAULT 'info', -- 'emergency', 'reminder', 'appointment', 'report', 'health', 'system'
    is_read BOOLEAN DEFAULT FALSE,
    action_link TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =========================================================
-- INDEXES FOR MAXIMUM QUERY PERFORMANCE
-- =========================================================
CREATE INDEX IF NOT EXISTS idx_pregnancy_profiles_user ON public.pregnancy_profiles(user_id);
CREATE INDEX IF NOT EXISTS idx_health_records_user_type ON public.health_records(user_id, record_type, recorded_at DESC);
CREATE INDEX IF NOT EXISTS idx_symptom_logs_user ON public.symptom_logs(user_id, logged_at DESC);
CREATE INDEX IF NOT EXISTS idx_medical_reports_user ON public.medical_reports(user_id, report_date DESC);
CREATE INDEX IF NOT EXISTS idx_appointments_user ON public.appointments(user_id, appointment_date);
CREATE INDEX IF NOT EXISTS idx_reminders_user ON public.reminders(user_id, reminder_date);
CREATE INDEX IF NOT EXISTS idx_emergency_contacts_user ON public.emergency_contacts(user_id);
CREATE INDEX IF NOT EXISTS idx_emergency_alerts_user ON public.emergency_alerts(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_notifications_user ON public.notifications(user_id, is_read, created_at DESC);

-- =========================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- =========================================================

-- Enable RLS on all tables
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pregnancy_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.health_records ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.symptom_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.medical_reports ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.reminders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.emergency_contacts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.personal_doctors ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.emergency_alerts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

-- 1. Profiles
CREATE POLICY "Users can view own profile" ON public.profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON public.profiles FOR UPDATE USING (auth.uid() = id);
CREATE POLICY "Users can insert own profile" ON public.profiles FOR INSERT WITH CHECK (auth.uid() = id);

-- 2. Pregnancy Profiles
CREATE POLICY "Users can CRUD own pregnancy profile" ON public.pregnancy_profiles FOR ALL USING (auth.uid() = user_id);

-- 3. Health Records
CREATE POLICY "Users can CRUD own health records" ON public.health_records FOR ALL USING (auth.uid() = user_id);

-- 4. Symptom Logs
CREATE POLICY "Users can CRUD own symptom logs" ON public.symptom_logs FOR ALL USING (auth.uid() = user_id);

-- 5. Medical Reports
CREATE POLICY "Users can CRUD own medical reports" ON public.medical_reports FOR ALL USING (auth.uid() = user_id);

-- 6. Appointments
CREATE POLICY "Users can CRUD own appointments" ON public.appointments FOR ALL USING (auth.uid() = user_id);

-- 7. Reminders
CREATE POLICY "Users can CRUD own reminders" ON public.reminders FOR ALL USING (auth.uid() = user_id);

-- 8. Emergency Contacts
CREATE POLICY "Users can CRUD own emergency contacts" ON public.emergency_contacts FOR ALL USING (auth.uid() = user_id);

-- 9. Personal Doctors
CREATE POLICY "Users can CRUD own personal doctors" ON public.personal_doctors FOR ALL USING (auth.uid() = user_id);

-- 10. Emergency Alerts
CREATE POLICY "Users can CRUD own emergency alerts" ON public.emergency_alerts FOR ALL USING (auth.uid() = user_id);

-- 11. Notifications
CREATE POLICY "Users can CRUD own notifications" ON public.notifications FOR ALL USING (auth.uid() = user_id);
