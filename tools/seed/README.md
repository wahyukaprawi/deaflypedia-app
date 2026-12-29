# Seed data Firestore

`categories.json` = data kategori & lesson yang di V1 di-hardcode di
`signup_profile_picture_screen.dart` (`createGlobalCategories`, tidak pernah dipanggil).
Di V2 data ini **tidak ikut ter-bundle** ke aplikasi; app hanya membaca Firestore.

Struktur saat di-upload (sama seperti V1):

```
categories/{id}              { id, order, iconLockUrl, iconUnlockUrl }
categories/{id}/lessons/{lessonId}
                             { lessonTitle, lessonDescription, content[] }
```

Isi: 5 kategori × 3 lesson, 148 konten
(vocabulary, quiz, gif_quiz, gif_image_quiz, gif_image_matching_quiz,
gif_missing_word_quiz, gif_input_word_quiz).

> Script upload belum dibuat. Firestore yang dipakai adalah **prod**, jadi
> upload hanya dilakukan dengan sengaja dan setelah dibahas.
