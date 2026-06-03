# 🚀 دليل تحويل Geno Attendance إلى APK

---

## 📋 المحتويات
1. هيكل المشروع
2. المتطلبات
3. خطوات البناء بـ Android Studio
4. خطوات البناء بدون Android Studio (Command Line)
5. حل المشاكل الشائعة
6. ملاحظات الصلاحيات

---

## 🗂️ هيكل المشروع

```
GenoAttendance/
├── app/
│   ├── src/main/
│   │   ├── AndroidManifest.xml          ← صلاحيات الكاميرا والإنترنت
│   │   ├── assets/
│   │   │   └── index.html               ← تطبيق HTML الكامل
│   │   ├── java/com/geno/attendance/
│   │   │   └── MainActivity.java        ← الكود الأساسي
│   │   └── res/
│   │       ├── layout/activity_main.xml ← التصميم
│   │       ├── values/strings.xml
│   │       ├── values/styles.xml
│   │       ├── xml/file_paths.xml       ← FileProvider
│   │       └── mipmap-*/ic_launcher.png ← أيقونات
│   ├── build.gradle
│   └── proguard-rules.pro
├── build.gradle
├── settings.gradle
└── gradle.properties
```

---

## ✅ المتطلبات

| المتطلب | الإصدار |
|---------|---------|
| Android Studio | Hedgehog 2023.1.1 أو أحدث |
| JDK | 17 أو أحدث |
| Android SDK | API 34 |
| Gradle | 8.3+ |

---

## 🏗️ الطريقة الأولى: Android Studio (الأسهل)

### الخطوة 1: تثبيت Android Studio
- حمّل من: https://developer.android.com/studio
- ثبّته وافتح الـ SDK Manager
- حمّل: **Android 14 (API 34)** + **Android 7.0 (API 24)**

### الخطوة 2: فتح المشروع
1. افتح Android Studio
2. اختر **"Open"** (مش New Project)
3. اختر مجلد `GenoAttendance`
4. انتظر حتى تخلص **Gradle Sync** (دقيقتين تقريباً)

### الخطوة 3: بناء APK للتجربة (Debug)
```
Build → Build Bundle(s) / APK(s) → Build APK(s)
```
انتظر → هيظهر إشعار: **"Build successful"**  
اضغط **"locate"** → هتلاقي الـ APK في:
```
app/build/outputs/apk/debug/app-debug.apk
```

### الخطوة 4: بناء APK للنشر (Release) - اختياري
```
Build → Generate Signed Bundle / APK → APK → Next
```
- لازم تعمل **Keystore** (مفتاح توقيع) لأول مرة
- Keep: Key alias, password في مكان آمن
- اختر **release** → Finish

---

## 💻 الطريقة الثانية: Command Line (بدون Android Studio)

### المتطلبات
```bash
# تثبيت JDK 17
sudo apt install openjdk-17-jdk   # Linux
# أو حمّله من: https://adoptium.net/

# تثبيت Android Command Line Tools
# من: https://developer.android.com/studio#command-tools
```

### الخطوات
```bash
# 1. ادخل مجلد المشروع
cd GenoAttendance

# 2. اعمل gradlew executable
chmod +x gradlew

# 3. ابنِ APK
./gradlew assembleDebug

# 4. الملف هيكون في:
# app/build/outputs/apk/debug/app-debug.apk
```

---

## 📱 تثبيت APK على الجهاز

### طريقة 1: نقل مباشر
1. انقل ملف `app-debug.apk` للموبايل
2. افتحه من مدير الملفات
3. وافق على "السماح بتثبيت تطبيقات من مصادر مجهولة"
4. ثبّت ✅

### طريقة 2: ADB (للمطورين)
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

---

## 🔐 صلاحيات الكاميرا - كيف تعمل

التطبيق يطلب الصلاحيات تلقائياً عند أول تشغيل:

```
✅ CAMERA             ← لمسح QR codes
✅ READ_EXTERNAL_STORAGE  ← لاستيراد ملفات JSON
✅ WRITE_EXTERNAL_STORAGE ← لتصدير Excel/PDF
✅ INTERNET           ← لتحميل خطوط Google وـ CDN
```

**لو المستخدم رفض الكاميرا:**
- الـ QR Scanner هيطلب الإذن مرة تانية
- في الإعدادات: `الإعدادات → التطبيقات → Geno → الأذونات`

---

## 🐛 حل المشاكل الشائعة

### ❌ "Gradle Sync Failed"
```
الحل: File → Invalidate Caches → Restart
```

### ❌ "SDK not found"
```
الحل: افتح SDK Manager وحمّل API 34
```

### ❌ "Duplicate class"
```
الحل: في app/build.gradle أضف:
configurations.all {
    resolutionStrategy {
        force 'androidx.core:core:1.13.1'
    }
}
```

### ❌ الكاميرا مش شغالة في التطبيق
```
تأكد من:
1. صلاحية الكاميرا مفعّلة في الإعدادات
2. HTTPS مش مطلوب (assets تشتغل local)
3. في LogCat دوّر على "GenoAttendance" لأي أخطاء
```

### ❌ IndexedDB / Dexie.js مش شغال
```
الحل: مضمون في الكود - DomStorageEnabled=true, DatabaseEnabled=true
لو حصل مشكلة: امسح data التطبيق وأعد التشغيل
```

---

## 📊 معلومات التطبيق

| الخاصية | القيمة |
|---------|--------|
| Package ID | com.geno.attendance |
| Min Android | 7.0 (API 24) |
| Target Android | 14 (API 34) |
| حجم APK تقريبي | 4-6 MB |

---

## 🔄 تحديث HTML بدون إعادة بناء

لو عملت تعديل في HTML، الخطوات:
1. عدّل `app/src/main/assets/index.html`
2. `Build → Clean Project`
3. `Build → Rebuild Project`
4. بناء APK جديد

---

**✨ Geno Attendance - تطبيق نظام الحضور**
