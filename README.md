# IPTV Xtream Code App (Flutter)

بداية عملية لتطبيق Flutter يشبه IPTV Smarters لكن بشكل قانوني ومرن على Xtream Codes API.

## ما تم تجهيزه
- شاشة تسجيل دخول (Server URL + Username + Password).
- اتصال `player_api.php` للتحقق من بيانات الدخول.
- جلب وعرض تصنيفات البث المباشر (Live Categories).
- هيكلة ملفات قابلة للتوسع (Auth / Channels / Core).

## تشغيل المشروع
1. ثبّت Flutter SDK (قناة stable).
2. نفذ الأوامر:

```bash
flutter pub get
flutter run
```

## الخطوات القادمة للوصول لمستوى IPTV Smarters
- إضافة مشغل فيديو (`video_player` أو `better_player`).
- دعم Live / VOD / Series.
- EPG (دليل البرامج) + Favorites + Recent.
- دعم أكثر من مزود + حفظ الجلسات محليًا.
- تحسين UX للتلفزيون (Android TV) والريموت.

## ملاحظة
استخدم فقط مصادر محتوى مرخصة والتزم بقوانين حقوق النشر في بلدك.
