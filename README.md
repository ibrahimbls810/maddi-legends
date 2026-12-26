# Maddi Legends

Jeu de plateformes 2D nerveux inspiré de l'esprit de **Rayman Legends** (personnages, graphismes et musique générée originaux), empaqueté en **APK Android** natif et en **PWA**.

## Téléchargement direct (Samsung / Android)

- **APK installable (`v1.0.0`)** : [MaddiLegends.apk](https://github.com/ibrahimbls810/maddi-legends/releases/download/v1.0.0/MaddiLegends.apk)
- Compatibilité : Android 7.0 (`minSdk 24`) à Android 15+ (`targetSdk 35`) — compatible tous appareils Samsung Galaxy (ARM64, ARMv7, x86_64)
- Taille : ~330 Ko, hors ligne, plein écran paysage, contrôles tactiles multi-touch, sauvegarde locale persistante.

### Installation sur Samsung Galaxy
1. Ouvrez le lien de téléchargement ci-dessus dans Chrome ou Samsung Internet.
2. Une fois `MaddiLegends.apk` téléchargé, appuyez dessus depuis les notifications ou **Mes fichiers → Téléchargements**.
3. Si Samsung demande une autorisation :
   - Autorisez **Installer des applications inconnues** pour votre navigateur / Mes fichiers.
   - Sur One UI 6+ / 7+, si le **Bloqueur automatique** (*Auto Blocker*) bloque l'installation, désactivez-le temporairement dans **Paramètres → Sécurité et confidentialité → Bloqueur automatique**, installez le jeu, puis réactivez-le.
4. Lancez **Maddi Legends** depuis votre écran d'accueil.

## Contenu du jeu
- **3 mondes vivants** :
  1. **غابة التينسي المسحورة** — aventure classique, champignons rebondissants, sauts muraux, grappins et aide **Murfy**.
  2. **قلعة السحاب والعواصف** — îles flottantes, courants d'air ascendants, ponts friables, gardes à bouclier et jets de feu.
  3. **مهرجان الإيقاع الصاخب (`138 BPM`)** — course musicale synchronisée au rythme, tambours rebondissants et barrières à briser sur le beat.
- **Musique & SFX procéduraux** via Web Audio API.

## Recompiler l'APK
```bash
./build_apk.sh
```
Le script utilise `aapt2`, `javac`, `d8`, `zipalign` et `apksigner` (Android SDK Build-Tools 35.0.0 + platform android-35).

## التحميل على هواتف سامسونج (أندرويد)
حمّل الملف مباشرة من رابط [MaddiLegends.apk](https://github.com/ibrahimbls810/maddi-legends/releases/download/v1.0.0/MaddiLegends.apk)، ثم افتحه من **ملفاتي ← التنزيلات** واسمح بالتثبيت من مصادر غير معروفة (أو أوقف *الحاجز التلقائي* مؤقتًا في إعدادات الأمان على One UI إن ظهر تحذير).
