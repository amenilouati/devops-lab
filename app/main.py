
from fastapi import FastAPI

app = FastAPI(
    title="DevOps Platform API",
    description="API for our DevOps automation platform",
    version="1.0.0"
)

projects = [
    {"id": 1, "name": "GitLab CI/CD", "status": "active"},
    {"id": 2, "name": "Kubernetes", "status": "active"},
    {"id": 3, "name": "Terraform", "status": "planned"}
]


@app.get("/")
def root():
    return {
        "message": "Welcome to DevOps Platform API",
        "status": "running"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }


@app.get("/projects")
def get_projects():
    return projects
