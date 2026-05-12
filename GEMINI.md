# AfriSphere: AI-Powered African Social Ecosystem

AfriSphere is a social media and creator platform designed for African realities, focusing on mobile money integration, multilingual AI, and secure social commerce.

## Project Progress

### Phase 1: Foundation & Design System
- [x] Initialize Flutter Project (Android, iOS, Web)
- [x] Setup `AfrisphereTheme` (Syne & Inter fonts, Custom Palette)
- [x] Implement Navigation Shell
- [x] Create Shared UI Components (PostCard, CreatorCard, TagWidget, WalletBalanceCard)

### Phase 2: Core UI Modules
- [x] Home Feed & Discovery
- [x] Creator Studio Dashboard
- [x] Commerce Marketplace
- [x] Wallet & Payments
- [x] Safety & Moderation Center

### Phase 3: Backend & AI Integration
- [x] Supabase Auth & DB Setup (Auth infrastructure implemented)
- [x] Mobile Money API Mock/Integration (PaymentService implemented)
- [x] AI Service (Multilingual & Toxicity) Integration (AiService implemented)

## Recent Updates
- **Auth:** Implemented `AuthService` with Supabase. Added `LoginPage` and `RegisterPage`.
- **Payments:** Created `PaymentService` to handle mobile money logic and escrow simulations.
- **AI:** Developed `AiService` for multilingual translation, toxicity detection, and brand matching simulations.
- **State Management:** Integrated `flutter_riverpod` for global state management.


---

## Technical Stack
- **Frontend:** Flutter
- **Backend:** Supabase
- **AI Service:** Python / FastAPI
- **Design Inspiration:** `afrisphere_full_ui_ux.html`
