-- Schéma pour CoopIvoire

-- 1. Table des membres
CREATE TABLE IF NOT EXISTS members (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT,
  plot_size DECIMAL, -- en hectares
  crop_type TEXT, -- Cacao, Anacarde, Café, Coton, Hévéa
  status TEXT DEFAULT 'Actif', -- Actif, Suspendu
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- 2. Table des cotisations
CREATE TABLE IF NOT EXISTS contributions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  member_id UUID REFERENCES members(id) ON DELETE CASCADE,
  amount INTEGER NOT NULL,
  status TEXT DEFAULT 'Payé', -- Payé, En retard
  date DATE DEFAULT CURRENT_DATE
);

-- 3. Table des collectes (pesées)
CREATE TABLE IF NOT EXISTS collections (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  member_id UUID REFERENCES members(id) ON DELETE CASCADE,
  product TEXT NOT NULL,
  weight DECIMAL NOT NULL, -- en kg
  quality TEXT, -- Grade A, Grade B, etc.
  lot_number TEXT,
  date TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW())
);

-- 4. Table des demandes B2B
CREATE TABLE IF NOT EXISTS purchase_requests (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  product TEXT NOT NULL,
  requested_weight DECIMAL,
  buyer_name TEXT,
  contact_info TEXT,
  status TEXT DEFAULT 'En attente'
);

-- Activer RLS pour toutes les tables
ALTER TABLE members ENABLE ROW LEVEL SECURITY;
ALTER TABLE contributions ENABLE ROW LEVEL SECURITY;
ALTER TABLE collections ENABLE ROW LEVEL SECURITY;
ALTER TABLE purchase_requests ENABLE ROW LEVEL SECURITY;

-- Créer des politiques publiques (pour démo)
CREATE POLICY "Public Access" ON members FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON contributions FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON collections FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public Access" ON purchase_requests FOR ALL USING (true) WITH CHECK (true);