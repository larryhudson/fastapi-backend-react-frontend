from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI(
    title="FastAPI backend with React frontend starter",
    description="Update me!",
    version="0.0.1",
)


@app.get("/")
def read_root():
    return {"message": "Hello, World!"}


class Todo(BaseModel):
    id: int
    title: str
    description: str
    completed: bool


@app.get("/todos", response_model=list[Todo])
def get_todos():
    return [
        Todo(id=1, title="Buy groceries", description="Buy groceries", completed=False),
    ]
