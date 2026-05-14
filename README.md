[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/kOqwghv0)
# ML Project — Предсказание цены косметических продуктов Sephora на основе характеристик продукта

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


**Задача:** Регрессия — предсказание цены косметического продукта (price_usd) на основе его характеристик.

**Датасет:** [Sephora Products and Skincare Reviews](https://www.kaggle.com/datasets/liguodongduo/sephora-products-and-skincare-reviews) (Kaggle, March 2023)

**Целевая метрика:** 
- **MAE** (Mean Absolute Error) — основная метрика, интерпретируемая в долларах
- **RMSE** — для оценки влияния выбросов
- **R²** — доля объяснённой дисперсии


## Структура репозитория
```

├── data/
│ ├── product_info.csv # Исходный датасет
│ ├── products_cleaned.csv # Очищенные данные
│ ├── experiments_results.csv # Результаты экспериментов
│ ├── feature_importance.csv # Важность признаков
│ └── split_info.txt # Информация о сплите
├── models/
│ ├── best_model.pkl # Лучшая обученная модель
│ └── scaler.pkl # Стандартизатор
├── notebooks/
│ └── analyse.ipynb # Полный анализ (EDA + моделирование)
├── presentation/
│ ├── eda_plots.png
│ ├── models_comparison.png
│ └── feature_importance.png
├── report/
│ ├── report_sr1.md
│ └── report.md
├── src/ # Будет заполнено в CP3
├── tests/ # Будет заполнено в CP3
├── requirements.txt
├── Makefile # Для линтинга
└── README.md
```

## Запуск

## Быстрый старт

```bash
# 1. Клонировать репозиторий
git clone https://github.com/hsemlcourse/hseml-group-project-azabus.git
cd hseml-group-project-azabus

# 2. Создать виртуальное окружение
python -m venv .venv
source .venv/bin/activate  # Linux/macOS
# .venv\Scripts\activate   # Windows

# 3. Установить зависимости
pip install -r requirements.txt

# 4. Запустить Jupyter Notebook
jupyter notebook notebooks/analyse.ipynb

# 5. Запустить линтер (flake8)
make lint

## Данные
- `data/raw/` — исходные файлы
- `data/processed/` — предобработанные данные


## Результаты

| Модель | MAE | RMSE | R² |
|--------|-----|------|-----|
| Linear Regression | $30.05 | $47.28 | 0.07 |
| Ridge Regression | $30.05 | $47.28 | 0.07 |
| Lasso Regression | $30.05 | $47.28 | 0.07 |
| Random Forest | $22.20 | $38.05 | 0.40 |
| Gradient Boosting | $24.81 | $41.16 | 0.30 |
| **Gradient Boosting (optimized)** | **$20.13** | **$38.18** | **0.40** |

**Лучшая модель:** Gradient Boosting (optimized) с параметрами:
- `learning_rate`: 0.1
- `max_depth`: 7
- `n_estimators`: 200
- `subsample`: 1.0

**Финальные результаты на тестовой выборке:**
- MAE: $21.00
- RMSE: $37.77
- R²: 0.3778


## Отчёт
Отчет по этапу СР1 : [`report/report_sr1.md`](report/report_sr1.md)
тчет по этапу СР2 : [`report/report_sr2.md`](report/report_sr2.md)
Финальный отчёт: [`report/report.md`](report/report.md)
