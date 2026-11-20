# Демо

Застосунок для [Вулика](https://github.com/maksym-hrytsenko/vulyk), мого особистого iPhone-хабу.
Окремо не встановлюється: хаб підтягує цей репозиторій і вбудовує його через контракт `HubModule`.

## Структура

| Шлях | Що там |
| --- | --- |
| `vulyk-module.json` | Ідентифікатор, Swift-модуль, точка входу, системні дозволи — читає хаб під час збірки |
| `Sources/DemoApp/DemoAppModule.swift` | Точка входу: назва, іконка, налаштування, перший екран |
| `Sources/DemoApp/Resources/*.lproj` | Тексти інтерфейсу uk / ru / en |
| `Tests/DemoAppTests` | Тести логіки (`swift test`) |

## Розробка

1. Тримай [`vulyk-kit`](https://github.com/maksym-hrytsenko/vulyk-kit) поруч: `../vulyk-kit` (пакет посилається на нього відносним шляхом).
2. Логіку перевіряй `swift test`, екрани — через `#Preview` у Xcode (`open Package.swift`).
3. На телефоні: у теці хабу `make local` — збере хаб із робочої копії цього репозиторію.
4. Готове — коміт і `git push`. Щотижневий `make weekly` у хабі забере версію з гілки `main`.
