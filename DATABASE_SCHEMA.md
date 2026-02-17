# Proposition de Base de Données - Plateforme CAA (Club Aériens d'Affaires)

## 1. Vue d'ensemble

Plateforme multi-tenant pour gestion d'un club aérien avec programme de fidélité Horizons, réservations de vols, partenaires commerciaux et boutique duty-free.

**Technologies recommandées:**
- PostgreSQL (production) ou Firebase Firestore (scalabilité)
- Authentification: Firebase Auth ou JWT
- Cache: Redis pour sessions et données fréquentes

---

## 2. Architecture des Tables/Collections

### **2.1 UTILISATEURS (Users)**

**Rôle**: Stockage des profils utilisateurs de la plateforme
**Objectif**: Gérer les identifiants, informations personnelles, statut Horizons et préférences utilisateur

```sql
CREATE TABLE users (
  id BIGINT PRIMARY KEY,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(20),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  avatar_url VARCHAR(500),
  
  -- Statut Horizons
  horizons_tier VARCHAR(50), -- 'wenge', 'cobalt', 'gold', 'diamond'
  total_miles BIGINT DEFAULT 0,
  total_flights INT DEFAULT 0,
  
  -- Préférences
  push_notifications BOOLEAN DEFAULT true,
  dark_mode BOOLEAN DEFAULT false,
  language VARCHAR(10) DEFAULT 'fr',
  
  -- Métadonnées
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  
  INDEXES: (email, phone, horizons_tier)
);
```

### **2.2 AUTHENTIFICATION & SESSIONS**

**Rôle**: Gestion des sessions et tokens d'authentification
**Objectif**: Tracer les connexions utilisateur, valider les tokens JWT, gérer les tentatives de connexion échouées

```sql
CREATE TABLE auth_sessions (
  id VARCHAR(50) PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  token VARCHAR(500) UNIQUE NOT NULL,
  refresh_token VARCHAR(500),
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  user_agent VARCHAR(500),
  
  INDEXES: (user_id, expires_at)
);

**Rôle**: Audit des tentatives de connexion
**Objectif**: Détecter les attaques par force brute et monitorer la sécurité

```sql
CREATE TABLE login_attempts (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(255),
  ip_address VARCHAR(50),
  success BOOLEAN,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (email, created_at)
);
```

### **2.3 VOLS (Flights)**

**Rôle**: Catalogue des vols disponibles
**Objectif**: Stocker les informations de tous les vols (itinéraires, horaires, statut, capacité) pour réservation et suivi

```sql
CREATE TABLE flights (
  id BIGINT PRIMARY KEY,
  flight_number VARCHAR(20) NOT NULL UNIQUE,
  airline VARCHAR(100),
  
  -- Itinéraire
  origin_code VARCHAR(3) NOT NULL,
  origin_name VARCHAR(100),
  destination_code VARCHAR(3) NOT NULL,
  destination_name VARCHAR(100),
  
  -- Horaires
  departure_date DATE NOT NULL,
  departure_time TIME NOT NULL,
  arrival_time TIME NOT NULL,
  duration_minutes INT,
  
  -- Détails de l'appareil
  aircraft_type VARCHAR(50),
  total_seats INT,
  available_seats INT,
  
  -- Statuts
  status VARCHAR(50), -- 'scheduled', 'boarding', 'departed', 'cancelled'
  gate VARCHAR(10),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  INDEXES: (flight_number, departure_date, origin_code, destination_code)
);

**Rôle**: Réservations de vol utilisateur
**Objectif**: Enregistrer chaque réservation avec PNR, sieges, statut de check-in et miles gagnés

```sql
CREATE TABLE flight_bookings (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  flight_id BIGINT FOREIGN KEY REFERENCES flights(id),
  
  -- Informations réservation
  pnr VARCHAR(10) UNIQUE NOT NULL,
  seat_number VARCHAR(10),
  seat_class VARCHAR(20), -- 'economy', 'business', 'first'
  
  -- Statuts
  status VARCHAR(50), -- 'confirmed', 'checked_in', 'boarded', 'cancelled'
  check_in_open BOOLEAN DEFAULT false,
  checked_in_at TIMESTAMP,
  
  -- Miles
  miles_earned INT DEFAULT 0,
  
  booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (user_id, flight_id, pnr, status)
);

**Rôle**: Historique des check-ins
**Objectif**: Enregistrer quand et comment les utilisateurs ont fait leur check-in (mobile, comptoir, borne)

```sql
CREATE TABLE flight_check_ins (
  id BIGINT PRIMARY KEY,
  booking_id BIGINT FOREIGN KEY REFERENCES flight_bookings(id),
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  checked_in_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  check_in_method VARCHAR(50), -- 'mobile', 'counter', 'kiosk'
  
  INDEXES: (user_id, booking_id)
);
```

### **2.4 HORIZONS - Programme de Fidélité**

**Rôle**: Configuration et gestion du programme de loyauté
**Objectif**: Définir les avantages par tier (Wengé, Cobalt, Or, Diamant) avec déverrouillage progressif

```sql
CREATE TABLE horizons_benefits (
  id BIGINT PRIMARY KEY,
  tier VARCHAR(50), -- 'wenge', 'cobalt', 'gold', 'diamond'
  
  benefit_name VARCHAR(200) NOT NULL,
  description TEXT,
  icon_emoji VARCHAR(10),
  
  -- Déverrouillage
  min_miles_required INT,
  min_flights_required INT,
  is_unlocked BOOLEAN,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (tier)
);

**Rôle**: Avantages déverrouillés par utilisateur
**Objectif**: Tracker quels avantages chaque utilisateur a accès basé sur son tier et ses miles

```sql
CREATE TABLE horizons_user_benefits (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  benefit_id BIGINT FOREIGN KEY REFERENCES horizons_benefits(id),
  is_unlocked BOOLEAN DEFAULT false,
  unlocked_date TIMESTAMP,
  
  UNIQUE KEY (user_id, benefit_id),
  INDEXES: (user_id, is_unlocked)
);

**Rôle**: Journal de toutes les transactions de miles
**Objectif**: Tracer chaque gain/dépense de miles (vols, partenaires, produits) avec solde réconcilié

```sql
CREATE TABLE horizons_transaction_history (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  transaction_type VARCHAR(50), -- 'earn', 'redeem', 'adjustment'
  miles_amount INT,
  
  description VARCHAR(300),
  reference_id BIGINT, -- booking_id ou partner_id
  reference_type VARCHAR(50), -- 'flight', 'partner', 'product'
  
  balance_after BIGINT,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (user_id, created_at, transaction_type)
);

**Rôle**: Gestion du programme de parrainage
**Objectif**: Tracker les codes de parrainage, les parrainages complétés et les récompenses associées

```sql
CREATE TABLE horizons_referrals (
  id BIGINT PRIMARY KEY,
  referrer_user_id BIGINT FOREIGN KEY REFERENCES users(id),
  referred_user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  referral_code VARCHAR(20) UNIQUE NOT NULL,
  
  status VARCHAR(50), -- 'pending', 'completed', 'cancelled'
  miles_reward INT DEFAULT 0,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP,
  
  INDEXES: (referrer_user_id, referred_user_id, referral_code, status)
);
```

### **2.5 PARTENAIRES (Partners)**

**Rôle**: Classification des partenaires
**Objectif**: Organiser les partenaires par catégorie (hôtel, restaurant, boutique, wellness)

```sql
CREATE TABLE partner_categories (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE, -- 'hotel', 'restaurant', 'boutique', 'wellness'
  icon VARCHAR(10),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

**Rôle**: Annuaire des partenaires commerciaux
**Objectif**: Stocker tous les partenaires avec leurs offres, localisation, images et tier requis

```sql
CREATE TABLE partners (
  id BIGINT PRIMARY KEY,
  partner_name VARCHAR(200) NOT NULL,
  category_id INT FOREIGN KEY REFERENCES partner_categories(id),
  
  -- Localisation
  city VARCHAR(100),
  country VARCHAR(100),
  latitude DECIMAL(10, 8),
  longitude DECIMAL(11, 8),
  address VARCHAR(300),
  phone VARCHAR(20),
  website VARCHAR(500),
  
  -- Images et données visuelles
  logo_url VARCHAR(500),
  cover_image_url VARCHAR(500),
  
  -- Offres
  discount_percentage INT,
  discount_description VARCHAR(300),
  
  -- Statut
  horizon_tier_required VARCHAR(50), -- tier minimum requis
  is_active BOOLEAN DEFAULT true,
  
  -- Métadonnées
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  INDEXES: (city, category_id, horizons_tier_required)
);

**Rôle**: Avis et notes sur les partenaires
**Objectif**: Permettre aux utilisateurs de noter et reviewer les partenaires (1-5 étoiles)

```sql
CREATE TABLE partner_ratings (
  id BIGINT PRIMARY KEY,
  partner_id BIGINT FOREIGN KEY REFERENCES partners(id),
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  rating DECIMAL(2,1), -- 1.0 - 5.0
  review TEXT,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  UNIQUE KEY (partner_id, user_id),
  INDEXES: (partner_id)
);

**Rôle**: Historique des visites chez partenaires
**Objectif**: Enregistrer quand les utilisateurs visitent un partenaire, montants dépensés et miles gagnés

```sql
CREATE TABLE partner_visits (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  partner_id BIGINT FOREIGN KEY REFERENCES partners(id),
  
  visit_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  amount_spent DECIMAL(10, 2),
  miles_earned INT,
  
  INDEXES: (user_id, partner_id, visit_date)
);
```

### **2.6 DUTY-FREE BOUTIQUE (Products)**

**Rôle**: Catégorisation des produits duty-free
**Objectif**: Organiser les produits par catégorie (parfums, alcools, chocolats, montres, etc.)

```sql
CREATE TABLE product_categories (
  id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE, -- 'perfume', 'alcohol', 'chocolate', 'watches', etc.
  icon VARCHAR(10),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

**Rôle**: Catalogue complet des produits duty-free
**Objectif**: Stocker tous les produits avec prix (FC/USD/Miles), images, options de livraison et stock

```sql
CREATE TABLE products (
  id BIGINT PRIMARY KEY,
  product_name VARCHAR(300) NOT NULL,
  category_id INT FOREIGN KEY REFERENCES product_categories(id),
  
  -- Images
  image_url VARCHAR(500),
  secondary_images JSON, -- array d'URLs
  
  -- Tarification
  price_fc DECIMAL(12, 2),
  price_usd DECIMAL(10, 2),
  price_miles INT, -- alternative miles pricing
  
  -- Options de livraison
  delivery_options JSON, -- ['inflight', 'airport', 'hotel']
  
  -- Stock
  stock_quantity INT,
  is_available BOOLEAN DEFAULT true,
  
  -- Métadonnées
  description TEXT,
  brand VARCHAR(100),
  origin_country VARCHAR(100),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  INDEXES: (category_id, is_available)
);

**Rôle**: Gestion de l'inventaire par localisation
**Objectif**: Tracker les quantités disponibles/réservées pour chaque produit par entrepôt (Kinshasa, Lubumbashi, Goma)

```sql
CREATE TABLE product_inventory (
  id BIGINT PRIMARY KEY,
  product_id BIGINT FOREIGN KEY REFERENCES products(id),
  warehouse_location VARCHAR(50), -- 'KIN', 'LUM', 'GOM'
  
  quantity_available INT,
  quantity_reserved INT,
  last_updated TIMESTAMP,
  
  UNIQUE KEY (product_id, warehouse_location),
  INDEXES: (product_id)
);
```

### **2.7 PANIER & COMMANDES (Shopping Cart & Orders)**

**Rôle**: Paniers d'achat utilisateur
**Objectif**: Stocker temporairement les articles sélectionnés avant achat

```sql
CREATE TABLE shopping_carts (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  UNIQUE KEY (user_id),
  INDEXES: (user_id)
);

**Rôle**: Produits dans le panier
**Objectif**: Lister les items du panier avec quantités et options de livraison

```sql
CREATE TABLE cart_items (
  id BIGINT PRIMARY KEY,
  cart_id BIGINT FOREIGN KEY REFERENCES shopping_carts(id),
  product_id BIGINT FOREIGN KEY REFERENCES products(id),
  
  quantity INT NOT NULL,
  selected_delivery_option VARCHAR(50),
  
  added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (cart_id, product_id)
);

**Rôle**: Commandes finalisées
**Objectif**: Enregistrer chaque commande avec statut, montant total, livraison et miles utilisés

```sql
CREATE TABLE orders (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  order_number VARCHAR(20) UNIQUE NOT NULL,
  status VARCHAR(50), -- 'pending', 'confirmed', 'shipped', 'delivered', 'cancelled'
  
  -- Totaux
  subtotal DECIMAL(12, 2),
  taxes DECIMAL(10, 2),
  total_amount DECIMAL(12, 2),
  miles_used INT DEFAULT 0,
  
  -- Livraison
  delivery_option VARCHAR(50), -- 'inflight', 'airport', 'hotel'
  delivery_address VARCHAR(500),
  estimated_delivery DATE,
  actual_delivery_date DATE,
  
  -- Métadonnées
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  paid_at TIMESTAMP,
  shipped_at TIMESTAMP,
  
  INDEXES: (user_id, order_number, status, created_at)
);

**Rôle**: Articles dans chaque commande
**Objectif**: Détailler le contenu de chaque commande avec quantités et prix

```sql
CREATE TABLE order_items (
  id BIGINT PRIMARY KEY,
  order_id BIGINT FOREIGN KEY REFERENCES orders(id),
  product_id BIGINT FOREIGN KEY REFERENCES products(id),
  
  quantity INT,
  unit_price DECIMAL(12, 2),
  total_price DECIMAL(12, 2),
  
  INDEXES: (order_id, product_id)
);
```

### **2.8 PAIEMENTS (Payments)**

**Rôle**: Méthodes de paiement utilisateur
**Objectif**: Stocker les moyens de paiement (M-Pesa, Orange Money, Airtel, Cartes, Miles) de chaque utilisateur

```sql
CREATE TABLE payment_methods (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  method_type VARCHAR(50), -- 'm-pesa', 'orange-money', 'airtel', 'miles', 'card'
  
  -- Pour mobile money
  phone_number VARCHAR(20),
  provider VARCHAR(50),
  is_verified BOOLEAN DEFAULT false,
  verification_date TIMESTAMP,
  
  -- Pour cartes
  card_last_4 VARCHAR(4),
  card_brand VARCHAR(50),
  expiry_month INT,
  expiry_year INT,
  
  is_default BOOLEAN DEFAULT false,
  is_active BOOLEAN DEFAULT true,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (user_id, is_default)
);

**Rôle**: Historique de toutes les transactions
**Objectif**: Audit complet de chaque paiement/remboursement avec statut et trace du provider

```sql
CREATE TABLE transactions (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  order_id BIGINT FOREIGN KEY REFERENCES orders(id),
  payment_method_id BIGINT FOREIGN KEY REFERENCES payment_methods(id),
  
  transaction_type VARCHAR(50), -- 'payment', 'refund'
  amount DECIMAL(12, 2),
  currency VARCHAR(10), -- 'FC', 'USD'
  
  status VARCHAR(50), -- 'pending', 'completed', 'failed', 'refunded'
  
  external_reference VARCHAR(100), -- référence du provider
  error_message TEXT,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP,
  
  INDEXES: (user_id, status, created_at)
);
```

### **2.9 NOTIFICATIONS**

**Rôle**: Centre de notifications utilisateur
**Objectif**: Stocker toutes les notifications (mises à jour vol, confirmations, offres partenaires, miles) avec statut de lecture

```sql
CREATE TABLE notifications (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  title VARCHAR(200) NOT NULL,
  message TEXT NOT NULL,
  
  notification_type VARCHAR(50), -- 'flight_update', 'booking_confirmation', 'partner_offer', 'miles_earned', 'order_update'
  
  -- Lien vers l'entité pertinente
  reference_type VARCHAR(50), -- 'flight', 'booking', 'partner', 'order'
  reference_id BIGINT,
  
  is_read BOOLEAN DEFAULT false,
  action_url VARCHAR(500),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  read_at TIMESTAMP,
  
  INDEXES: (user_id, is_read, created_at)
);

**Rôle**: Préférences de notification utilisateur
**Objectif**: Gérer les canaux (push, email, SMS) et types de notifications activés par utilisateur

```sql
CREATE TABLE notification_preferences (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  flight_updates BOOLEAN DEFAULT true,
  booking_confirmations BOOLEAN DEFAULT true,
  partner_offers BOOLEAN DEFAULT true,
  miles_updates BOOLEAN DEFAULT true,
  order_updates BOOLEAN DEFAULT true,
  
  push_enabled BOOLEAN DEFAULT true,
  email_enabled BOOLEAN DEFAULT false,
  sms_enabled BOOLEAN DEFAULT false,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  
  UNIQUE KEY (user_id)
);
```

### **2.10 SUPPORT CLIENT**

**Rôle**: Gestion des tickets support
**Objectif**: Créer, tracker et résoudre les demandes client (réservations, paiements, techniques)

```sql
CREATE TABLE support_tickets (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  subject VARCHAR(300) NOT NULL,
  description TEXT NOT NULL,
  category VARCHAR(50), -- 'booking', 'payment', 'technical', 'general', 'complaint'
  
  status VARCHAR(50), -- 'open', 'in_progress', 'resolved', 'closed'
  priority VARCHAR(50), -- 'low', 'medium', 'high', 'urgent'
  
  assigned_to BIGINT, -- staff member id
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP,
  resolved_at TIMESTAMP,
  
  INDEXES: (user_id, status, created_at)
);

**Rôle**: Conversation dans les tickets
**Objectif**: Stocker chaque message dans un ticket avec pièces jointes optionnelles

```sql
CREATE TABLE support_messages (
  id BIGINT PRIMARY KEY,
  ticket_id BIGINT FOREIGN KEY REFERENCES support_tickets(id),
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  message TEXT NOT NULL,
  attachment_url VARCHAR(500),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (ticket_id, created_at)
);
```

### **2.11 ANALYTICS & AUDIT**

**Rôle**: Logs d'activité utilisateur
**Objectif**: Tracer chaque action utilisateur (login, booking, paiement) pour analytics et debugging

```sql
CREATE TABLE user_activity_logs (
  id BIGINT PRIMARY KEY,
  user_id BIGINT FOREIGN KEY REFERENCES users(id),
  
  action VARCHAR(100), -- 'login', 'booking', 'payment', 'view_partner'
  resource_type VARCHAR(50),
  resource_id BIGINT,
  
  ip_address VARCHAR(50),
  user_agent VARCHAR(500),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (user_id, action, created_at)
);

**Rôle**: Audit des actions système
**Objectif**: Tracker tous les changements admin/système avec avant/après pour conformité réglementaire

```sql
CREATE TABLE system_audit_logs (
  id BIGINT PRIMARY KEY,
  actor_id BIGINT, -- admin id
  
  action VARCHAR(100),
  resource_type VARCHAR(50),
  resource_id BIGINT,
  
  old_values JSON,
  new_values JSON,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEXES: (actor_id, created_at)
);

**Rôle**: Métriques journalières consolidées
**Objectif**: Agréger les KPIs quotidiens (utilisateurs actifs, réservations, revenus) pour reporting optimisé

```sql
CREATE TABLE analytics_daily_aggregates (
  id INT PRIMARY KEY AUTO_INCREMENT,
  date DATE NOT NULL,
  
  total_users INT,
  active_users INT,
  new_bookings INT,
  total_miles_earned BIGINT,
  total_revenue DECIMAL(15, 2),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  UNIQUE KEY (date)
);
```

---

## 3. Diagramme de Relations

```
Users
  ├── Flight_Bookings → Flights
  ├── Horizons_Transaction_History
  ├── Horizons_User_Benefits → Horizons_Benefits
  ├── Horizons_Referrals
  ├── Partner_Ratings → Partners
  ├── Partner_Visits → Partners
  ├── Shopping_Carts
  │   └── Cart_Items → Products
  ├── Orders
  │   └── Order_Items → Products
  ├── Transactions → Payment_Methods
  ├── Notifications
  └── Support_Tickets
      └── Support_Messages
```

---

## 4. Stratégies de Sécurité

### 4.1 Données Sensibles
- Hachage des mots de passe (bcrypt)
- Tokens JWT avec rotation (15min expiry)
- Chiffrement des numéros de cartes (PCI DSS)
- Chiffrement des numéros de téléphone mobile money

### 4.2 Accès aux Données
- Row-level security (RLS) avec user_id
- Api keys avec rate limiting
- Audit logs pour toutes les transactions

### 4.3 Conformité
- RGPD: droit à l'oubli implémenté
- Anonymisation des données > 2 ans
- Politique de rétention: logs = 1 an, données utilisateurs = 7 ans

---

## 5. Indexation Recommandée

```sql
-- Performance pour requêtes fréquentes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_bookings_user_date ON flight_bookings(user_id, booking_date DESC);
CREATE INDEX idx_orders_user_status ON orders(user_id, status);
CREATE INDEX idx_products_category ON products(category_id, is_available);
CREATE INDEX idx_transactions_created ON transactions(created_at DESC);
```

---

## 6. Considérations de Scalabilité

### Base de Données
- **Read Replicas** pour analytics
- **Sharding** par `user_id` si croissance > 10M usuarios
- **Partitioning** par date pour transactions/logs

### Caching
- Redis pour sessions (TTL 24h)
- Cache de produits actifs
- Cache de tarifs partenaires (TTL 1h)

### Asynchrone
- Queues pour notifications (email/SMS)
- Batch processing pour analytics
- Event streaming pour real-time updates

---

## 7. Migration et Données de Test

### Données d'Amorçage
```sql
-- Catégories
INSERT INTO partner_categories VALUES (1, 'hotel', '🏨');
INSERT INTO partner_categories VALUES (2, 'restaurant', '🍽️');
INSERT INTO product_categories VALUES (1, 'perfume', '💐');
```

### Migration de Déploiement
- Versionnement des schémas (Flyway/Liquibase)
- Test en staging avant production
- Rollback scripts pour chaque migration

---

## 8. Monitoring et Alertes

```
Métriques Critiques:
- Response time queries (SLA: < 200ms)
- Taille DB (alerte si > 80% capacity)
- Transactions échouées (alerte si > 1%)
- Erreurs d'authentification (détection de brute force)
```

---

## 9. Variables d'Environnement Backend Requises

```bash
DATABASE_URL=postgresql://user:pass@host:5432/caa_prod
REDIS_URL=redis://host:6379
JWT_SECRET=xxxx
FIREBASE_API_KEY=xxxx
STRIPE_SECRET_KEY=xxxx (si paiements par carte)
```

---

## 10. Estimation des Volumes

| Entité | Volume Initial | Volume Annuel |
|--------|---|---|
| Users | 10K | +50% |
| Bookings | 50K | +300K |
| Orders | 5K | +30K |
| Transactions | 15K | +100K |
| Activities Logs | 500K | +5M |

**Recommandation**: Base 50GB initial, scaling à 200GB annuel.
