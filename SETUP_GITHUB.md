# CANVA MOB — GitHub & Deployment Setup

Panduan langkah demi langkah untuk upload ke GitHub dan deploy ke Firebase + Vercel.

---

## 📋 Prerequisites

- [Node.js 18+](https://nodejs.org)
- [Git](https://git-scm.com)
- [Firebase CLI](https://firebase.google.com/docs/cli): `npm install -g firebase-tools`
- [Vercel CLI](https://vercel.com/docs/cli) (opsional): `npm install -g vercel`
- Akun [Firebase](https://console.firebase.google.com) (free tier OK untuk dev)
- Akun [GitHub](https://github.com)

---

## STEP 1 — Setup Firebase Project

### 1.1 Buat Project Firebase
1. Buka https://console.firebase.google.com
2. Klik **"Add project"**
3. Nama project: `canva-mob` (atau nama lain)
4. Enable Google Analytics (opsional)

### 1.2 Aktifkan Services
Di Firebase Console untuk project kamu:
- **Authentication** → Sign-in method → Enable **Email/Password**
- **Firestore Database** → Create database → Start in production mode
- **Storage** → Get started
- **Functions** → Get started (requires **Blaze plan** untuk deploy Functions)

### 1.3 Dapatkan Credentials

**Service Account (untuk backend):**
1. Firebase Console → Project Settings → Service Accounts
2. Klik **"Generate new private key"**
3. Simpan file JSON yang didownload (jangan commit ke git!)

**Client Config (untuk frontend):**
1. Firebase Console → Project Settings → Your apps
2. Klik ikon web (`</>`)
3. Register app, copy `firebaseConfig`

### 1.4 Update `.firebaserc`
Edit file `.firebaserc`, ganti `canva-mob` dengan Firebase Project ID kamu:
```json
{
  "projects": {
    "default": "YOUR-FIREBASE-PROJECT-ID",
    "production": "YOUR-FIREBASE-PROJECT-ID",
    "staging": "YOUR-FIREBASE-PROJECT-ID-staging"
  }
}
```

---

## STEP 2 — Setup Environment Variables

```bash
cp .env.example .env
```

Edit `.env` dengan credentials dari Firebase:

```bash
# Dari Service Account JSON
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY="-----BEGIN RSA PRIVATE KEY-----\n...\n-----END RSA PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com
FIREBASE_STORAGE_BUCKET=your-project.appspot.com

# Dari firebaseConfig di Console
FIREBASE_API_KEY=AIzaSy...
FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
FIREBASE_MESSAGING_SENDER_ID=1234567890
FIREBASE_APP_ID=1:1234567890:web:abcdef

# Generate random 32+ char string
JWT_SECRET=ganti-dengan-random-string-32-karakter-minimum

# Admin emails
ADMIN_EMAILS=email-kamu@gmail.com
```

> ⚠️ **JANGAN commit file `.env` ke git!** Sudah ada di `.gitignore`.

---

## STEP 3 — Upload ke GitHub

### 3.1 Buat Repository GitHub
1. Buka https://github.com/new
2. Nama repo: `canva-mob`
3. Visibility: Public atau Private
4. Jangan centang "Initialize this repository" (kita push dari lokal)

### 3.2 Init Git & Push

```bash
# Di folder project
git init
git add .
git commit -m "feat: initial CANVA MOB v1.0.0"

# Ganti dengan repo GitHub kamu
git remote add origin https://github.com/USERNAME/canva-mob.git
git branch -M main
git push -u origin main
```

---

## STEP 4 — Setup GitHub Actions Secrets

Di GitHub: **Settings → Secrets and variables → Actions → New repository secret**

| Secret Name | Value | Cara Dapat |
|-------------|-------|-----------|
| `FIREBASE_SERVICE_ACCOUNT` | Isi seluruh konten file JSON service account | Dari langkah 1.3 |
| `FIREBASE_TOKEN` | Token CLI Firebase | Jalankan `firebase login:ci` |
| `VERCEL_TOKEN` | API token Vercel | Vercel Dashboard → Settings → Tokens |
| `VERCEL_ORG_ID` | Org ID Vercel | Jalankan `vercel link`, lihat `.vercel/project.json` |
| `VERCEL_PROJECT_ID` | Project ID Vercel | Sama seperti di atas |

Di **Settings → Variables → Actions → New repository variable**:

| Variable Name | Value |
|---------------|-------|
| `FIREBASE_PROJECT_ID` | Firebase project ID kamu |

### Cara Dapat Firebase Token
```bash
firebase login:ci
# Copy token yang muncul
```

### Cara Dapat Vercel Credentials
```bash
vercel login
vercel link    # pilih atau buat project
cat .vercel/project.json
# orgId = VERCEL_ORG_ID
# projectId = VERCEL_PROJECT_ID
```

---

## STEP 5 — Deploy Manual (First Deploy)

### 5.1 Install Dependencies
```bash
npm install --legacy-peer-deps
cd functions && npm install && cd ..
```

### 5.2 Build
```bash
npm run build
cd functions && npm run build && cd ..
```

### 5.3 Login Firebase CLI
```bash
firebase login
firebase use YOUR-PROJECT-ID
```

### 5.4 Deploy Firebase
```bash
# Deploy semua sekaligus
firebase deploy

# Atau deploy per bagian
firebase deploy --only hosting       # Frontend
firebase deploy --only functions     # Backend API
firebase deploy --only firestore     # Rules + Indexes
firebase deploy --only storage       # Storage rules
```

### 5.5 Deploy Vercel (Frontend Only)
```bash
vercel --prod
```

---

## STEP 6 — Auto Deploy via GitHub Actions

Setelah secrets dikonfigurasi, setiap push ke `main` otomatis:
- ✅ Lint + TypeScript check
- ✅ Run unit tests
- ✅ Build TypeScript
- ✅ Deploy Firebase Hosting + Functions + Rules
- ✅ Deploy Vercel (frontend)

```bash
git add .
git commit -m "feat: your feature"
git push origin main
# → GitHub Actions mulai bekerja otomatis
```

Monitor di: **GitHub repo → Actions tab**

---

## STEP 7 — Verifikasi Deployment

Setelah deploy berhasil:

| URL | Deskripsi |
|-----|-----------|
| `https://your-project.web.app` | Landing page (Firebase) |
| `https://your-project.web.app/editor/` | Visual Editor (Firebase) |
| `https://your-app.vercel.app` | Landing page (Vercel) |
| `https://your-app.vercel.app/editor/` | Visual Editor (Vercel) |
| `https://us-central1-YOUR_PROJECT.cloudfunctions.net/api/health` | API health check |

---

## Troubleshooting

### Error: "Firebase Functions requires Blaze plan"
- Upgrade ke Blaze plan (pay-as-you-go, ada free tier yang besar)
- Atau jalankan backend lokal saja dengan `npm run dev`

### Error: "FIREBASE_PRIVATE_KEY is invalid"
- Pastikan key di `.env` menggunakan `\n` literal (bukan newline asli)
- Format: `FIREBASE_PRIVATE_KEY="-----BEGIN...-----\nline1\nline2\n-----END...-----\n"`

### Error: "Cannot find module" saat build
```bash
npm install --legacy-peer-deps
npm run build
```

### GitHub Actions gagal di "type-check"
- Normal jika ada TS errors kecil — CI dikonfigurasi dengan `continue-on-error: true`
- Fix errors dengan melihat output di Actions tab

---

## 🔒 Security Checklist

- [ ] `.env` tidak ter-commit (ada di `.gitignore`)
- [ ] Service account JSON tidak ter-commit
- [ ] Firebase Security Rules sudah di-review (`firestore.rules`, `storage.rules`)
- [ ] `ADMIN_EMAILS` diisi dengan email admin yang benar
- [ ] `JWT_SECRET` adalah random string 32+ karakter
- [ ] `CORS_ORIGINS` hanya berisi domain yang diizinkan

---

## 📞 Support

- **Issues**: GitHub Issues
- **Security**: Lihat `SECURITY.md`
- **Contributing**: Lihat `CONTRIBUTING.md`
