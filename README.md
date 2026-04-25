[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/kOqwghv0)
# ML Project — [Название проекта]

**Студент:** Забуселова Алена Николаевна

**Группа:** БИВ232


## Оглавление

1. [Описание задачи](#описание-задачи)
2. [Структура репозитория](#структура-репозитория)
3. [Запуски](#быстрый-старт)
4. [Данные](#данные)
5. [Результаты](#результаты)
7. [Отчёт](#отчёт)


## Описание задачи

<!-- Кратко опишите задачу: что предсказываем, какой датасет, метрика качества -->

**Задача:** Регрессия — предсказание цены косметического продукта (price_usd) на основе его характеристик.

**Датасет:** [Sephora Products and Skincare Reviews](https://www.kaggle.com/datasets/liguodongduo/sephora-products-and-skincare-reviews) (Kaggle, March 2023)

**Целевая метрика:** 
- **MAE** (Mean Absolute Error) — основная метрика, интерпретируемая в долларах
- **RMSE** — для оценки влияния выбросов
- **R²** — доля объяснённой дисперсии


## Структура репозитория
Опишите структуру проекта, сохранив при этом верхнеуровневые папки. Можно добавить новые при необходимости.
```
.
├── data
│   ├── product_info.csv # Исходный датасет (8494×27)
│   ├── products_cleaned.csv # Очищенные данные (8494×29)
│   └── split_info.txt # Информация о сплите и признаках
├── models                      # Сохранённые модели 
├── notebooks
│   └── analyse.ipynb # Полный анализ CP1 (EDA, очистка, фичи, сплит)
├── presentation                # Презентация для защиты
├── report
│   ├── images                  # Изображения для отчёта
│   └── report.md               # Финальный отчёт
├── src
│   ├── preprocessing.py        # Предобработка данных
│   └── modeling.py             # Обучение и оценка моделей
├── tests
│   └── test.py                 # Тесты пайплайна
├── requirements.txt
└── README.md
```

## Запуск

Этот блок замените способом запуска вашего сервиса.

---

```bash
# 1. Клонировать репозиторий
git clone https://github.com/hsemlcourse/hseml-group-project-azabus.git
cd hseml-group-project-azabus

# 2. Создать виртуальное окружение
python -m venv .venv
source .venv/bin/activate   # Linux/macOS
# .venv\Scripts\activate    # Windows

# 3. Установить зависимости
pip install -r requirements.txt

# 4. Запустить Jupyter Notebook
jupyter notebook notebooks/analyse.ipynb
## Данные
- `data/raw/` — исходные файлы
- `data/processed/` — предобработанные данные


## Результаты
Здесь коротко выпишите результаты.
| Модель | [Метрика 1] | [Метрика 2] | Примечание |
|--------|-------------|-------------|------------|
| Baseline | — | — | |
| Лучшая модель | — | — | |


## Отчёт
Отчет по этапу СР1 : [`report/report_sr1.md`](report/report_sr1.md)
Финальный отчёт: [`report/report.md`](report/report.md)
