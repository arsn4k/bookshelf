# Книжкова полиця

Навчальний книжковий інтернет-магазин на **Ruby on Rails 7.1**
(курсова робота: реєстрація, каталог, кошик, відгуки, зворотний зв'язок, доставка, оплата).

## Швидкий старт

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/rails server
```

Відкрийте http://localhost:3000

* Адміністратор: `admin@example.com` / `admin12345`
* Тести: `bundle exec rspec`

> Windows: якщо `bin/rails` не запускається, використовуйте `ruby bin/rails server`
> (або просто `rails server`).

## Інтерфейс
* **Світла / темна тема** — кнопка 🌙/☀️ у меню (вибір зберігається в браузері).
* **Мова UA / EN** — перемикач у меню (вибір зберігається в сесії). Переклади: `config/locales/uk.yml`, `config/locales/en.yml`.
* Стилі: `public/theme.css` (палітра задається CSS-змінними).
* Дані каталогу (назви книг, описи, категорії) зберігаються тією мовою, якою їх ввів адміністратор.

## База даних
Локально — SQLite (нічого встановлювати не потрібно). Для розгортання задайте
`DATABASE_URL` (PostgreSQL) і встановіть gems командою `BUNDLE_WITH=production bundle install`.

## Змінні середовища
| Змінна | Призначення |
|---|---|
| `ADMIN_PASSWORD` | пароль адміністратора для `db:seed` (за замовчуванням `admin12345`) |
| `ADMIN_EMAIL` | пошта, куди надходять повідомлення зворотного зв'язку |
| `LIQPAY_PUBLIC_KEY`, `LIQPAY_PRIVATE_KEY` | ключі платіжного шлюзу LiqPay |
| `DATABASE_URL`, `SECRET_KEY_BASE`, `APP_HOST` | розгортання (production) |

Без ключів LiqPay у режимі розробки на сторінці оплати є кнопка
«Імітувати успішну оплату».

## Розгортання на Render
Детальна інструкція — у курсовій (розділ 3.4). Коротко:
1. `bundle lock --add-platform x86_64-linux`, створіть `.ruby-version` (версія з `ruby -v`), закомітьте `Gemfile.lock`.
2. Завантажте проєкт на GitHub.
3. Render → New → Blueprint (файл `render.yaml`) або вручну: PostgreSQL + Web Service.
4. Змінні: `BUNDLE_WITH=production`, `DATABASE_URL`, `SECRET_KEY_BASE`, `RAILS_SERVE_STATIC_FILES=1`, `APP_HOST`, `ADMIN_PASSWORD`.
5. Build: `bundle install && bundle exec rails assets:precompile && bundle exec rails db:migrate` (для першого деплою додайте `&& bundle exec rails db:seed`).
6. Start: `bundle exec puma -C config/puma.rb`, Health check path: `/up`.

## Обкладинки книг
Файли кладуться в `public/covers/` і називаються за ISBN книги (`978-966-00-0001-0.jpg`).
Список назв для демонстраційних книг — у `public/covers/README.txt`.
Такі файли зберігаються в репозиторії, тому не зникають на Render.
