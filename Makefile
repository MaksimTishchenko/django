.PHONY: install run test shell migrate makemigrations collectstatic run-prod

install:
	poetry install

run:
	poetry run python src/manage.py runserver

test:
	poetry run python src/manage.py test polls

shell:
	poetry run python src/manage.py shell

migrate:
	poetry run python src/manage.py migrate

makemigrations:
	poetry run python src/manage.py makemigrations

collectstatic:
	poetry run python src/manage.py collectstatic --noinput

run-prod:
	DJANGO_DEBUG=False \
	poetry run gunicorn mysite.wsgi:application --bind 0.0.0.0:8000
