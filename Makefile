.PHONY: install api dashboard eval test

install:
	pip install -r requirements.txt

api:
	uvicorn app.main:app --reload

dashboard:
	streamlit run dashboard/streamlit_app.py

eval:
	python evals/run_evals.py

test:
	pytest -q
