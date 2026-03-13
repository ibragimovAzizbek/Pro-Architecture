# Flutter Professional Template

MVVM + Cubit + go_router + Dio + Repository Pattern + Injectable

---

## Arxitektura

```
lib/
├── core/                        # Butun loyihaga tegishli
│   ├── di/                      # Dependency Injection
│   ├── network/                 # Dio, Interceptor
│   ├── error/                   # Failure classlar, ErrorHandler
│   ├── storage/                 # SharedPreferences wrapper
│   └── router/                  # go_router
│
└── features/                    # Har bir feature mustaqil
    └── user/
        ├── data/                # API, Model, RepositoryImpl
        ├── domain/              # Entity, Abstract Repository
        └── presentation/        # Cubit, Screen
```

---

## Qatlamlar va mas'uliyat

```
View (Screen)
  └── faqat ko'rsatadi, hodisalarni Cubit ga yuboradi

Cubit (ViewModel)
  └── holatlarni boshqaradi, Repository dan ma'lumot so'raydi

Repository (Abstract)
  └── shartnoma — faqat "nima" qilishini bildiradi

RepositoryImpl (Data)
  └── haqiqiy API so'rovlari, LocalStorage

Model
  └── API JSON ↔ Domain Entity o'tkazuvchi

Entity (Domain)
  └── sof Dart class, hech qanday package yo'q
```

---

## Yangi feature qo'shish

1. `features/` ichida yangi papka yarating:
```
features/
└── post/
    ├── data/
    │   ├── models/post_model.dart
    │   └── repository/post_repository_impl.dart
    ├── domain/
    │   ├── entities/post.dart
    │   └── repository/post_repository.dart
    └── presentation/
        ├── cubit/post_cubit.dart
        ├── cubit/post_state.dart
        └── screens/post_screen.dart
```

2. Annotationlarni qo'ying:
```dart
@LazySingleton(as: PostRepository)
class PostRepositoryImpl implements PostRepository {}

@injectable
class PostCubit extends Cubit<PostState> {}
```

3. Code generation ishga tushiring:
```bash
dart run build_runner build --delete-conflicting-outputs
```

4. Route qo'shing — `app_router.dart` da.

---

## Code Generation

Har yangi `@injectable`, `@lazySingleton`, `@JsonSerializable` qo'shilganda:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Watch mode (o'zgarishlarni avtomatik kuzatadi):
```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

## Either — xatolik boshqaruvi

```dart
// Repository qaytaradi:
Future<Either<Failure, List<User>>> getUsers();

// Cubit da ishlatiladi:
final result = await _repository.getUsers();
result.fold(
  (failure) => emit(UserError(failure.message)), // Left = xatolik
  (users)   => emit(UserLoaded(users)),           // Right = muvaffaqiyat
);
```

---

## ScreenUtil — Responsive UI

```dart
// Raqamlardan keyin qo'shimcha:
16.w    // width
16.h    // height
16.sp   // font size
16.r    // radius

// Setup — app.dart da:
ScreenUtilInit(designSize: Size(375, 812), ...)
```

---

## Paketlar

| Paket | Maqsad |
|-------|--------|
| flutter_bloc | Cubit — state management |
| go_router | Navigatsiya |
| dio | HTTP client |
| either_dart | Either — xatolik boshqaruvi |
| get_it | Service locator |
| injectable | get_it uchun kod generatsiya |
| shared_preferences | Local storage |
| flutter_screenutil | Responsive UI |
| json_serializable | JSON kod generatsiya |
# Pro-Architecture
