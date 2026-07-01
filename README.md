<<<<<<< HEAD
# ai-document-review-platform
Production-style AI workflow for document intake, structured extraction, validation, decision routing, human review, evaluation, and monitoring
=======
# AI Document Review Platform

A production-style portfolio project for applied AI/ML engineering roles.

The system ingests operational documents, classifies document type, extracts structured fields, validates the result, recommends a workflow action, routes uncertain cases to human review, logs an audit trail, and exposes monitoring metrics.

This is intentionally framed as an administrative workflow system, not a clinical decision tool.

## What this demonstrates

- Document intake
- LLM-based structured extraction
- Pydantic validation
- Deterministic workflow decisioning
- Human-in-the-loop review
- Audit logging
- Evaluation harness
- Monitoring dashboard
- FastAPI backend
- Streamlit review UI

## Workflow

```text
Upload document
      ↓
Parse text
      ↓
Classify document type
      ↓
Extract structured fields
      ↓
Validate required fields
      ↓
Generate workflow decision
      ↓
Route to completion or human review
      ↓
Log metrics and audit events
```

## Supported document types

- `claim_review`
- `prior_authorization`
- `appeal_letter`
- `unknown`

## Recommended actions

- `approve_for_processing`
- `request_missing_information`
- `escalate_to_human_review`
- `reject_due_to_invalid_document`

## Tech stack

- Python
- FastAPI
- Pydantic
- SQLite
- OpenAI structured outputs, optional
- Streamlit
- pytest
- Docker

## Setup

```bash
cp .env.example .env
pip install -r requirements.txt
```

Add your API key to `.env` if you want LLM extraction:

```bash
OPENAI_API_KEY=your_key_here
OPENAI_MODEL=gpt-4o-mini
```

The project also runs without an API key using rule-based and regex fallbacks.

## Run the API

```bash
uvicorn app.main:app --reload
```

Open API docs:

```text
http://localhost:8000/docs
```

## Run the dashboard

In a second terminal:

```bash
streamlit run dashboard/streamlit_app.py
```

Open:

```text
http://localhost:8501
```

## Run with Docker

```bash
docker-compose up --build
```

API:

```text
http://localhost:8000
```

Dashboard:

```text
http://localhost:8501
```

## Try sample documents

Upload files from:

```text
data/synthetic_documents/
```

Good first files:

```text
data/synthetic_documents/claim_review_easy.txt
data/synthetic_documents/prior_authorization_missing_auth.txt
data/synthetic_documents/appeal_letter_easy.txt
data/synthetic_documents/unknown_document.txt
```

## Run evals

```bash
python evals/run_evals.py
```

This creates:

```text
reports/eval_report.json
```

The default eval uses fallback extraction so it can run locally without an API key.

## Run tests

```bash
pytest -q
```

## API endpoints

```text
GET  /health
POST /documents/upload
GET  /documents
GET  /documents/{document_id}
POST /documents/{document_id}/process
GET  /documents/{document_id}/decision
GET  /review-queue
POST /review-queue/{case_id}/resolve
GET  /metrics
```

## Production-style design choices

### The LLM does not own the workflow decision

The LLM classifies and extracts. The application validates and decides routing using deterministic rules.

This is safer and more realistic for high-volume operational workflows.

### Human review is explicit

Documents route to review when:

- confidence is low
- document type is unknown
- validation fails
- required fields are missing in ambiguous ways
- the workflow cannot safely complete

### Auditability is built in

The system logs:

- document uploads
- parsing events
- classification results
- extraction results
- validation results
- decisions
- review queue creation
- failures

### Evals are first-class

The `evals/` folder contains a golden dataset and evaluator for:

- classification accuracy
- field extraction accuracy
- missing-field detection
- decision accuracy
- JSON validity

## Suggested portfolio README addition after polishing

Once you have run real experiments, add a table like this:

| Version | Classification Accuracy | Field Accuracy | Decision Accuracy | Review Rate |
|---|---:|---:|---:|---:|
| rules + regex baseline | TBD | TBD | TBD | TBD |
| LLM extractor v1 | TBD | TBD | TBD | TBD |
| LLM extractor v2 | TBD | TBD | TBD | TBD |

## Future improvements

- OCR for scanned PDFs
- More document types
- Better confidence calibration
- Model routing by document complexity
- Prompt/version experiment tracking
- Reviewer feedback learning loop
- Retrieval over policy documents
- Postgres instead of SQLite
- Auth and role-based access control
>>>>>>> f87e1f1 (Set up project)
