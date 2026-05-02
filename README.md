# GEP – Système de Gestion

Application web développée avec **Django** pour la gestion global de l'entreprise :
- des opérations
- des commissions
- des dépenses
- des pertes
- des dettes
- des salaires
- du stock par service
-des bénéfices 

## Technologies
- Python
- Django
- PostgreSQL (production)
- SQLite (local)
- Bootstrap
- Git / GitHub

## Installation locale

```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver

Auteur:
MAMAN Soumaila
