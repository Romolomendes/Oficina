from fastapi import FastAPI, Request;
import uvicorn;

app = FastAPI();

@app.get("/")
def read_root():
    return {"message": "API Operacional"};

@app.post("/webhook")
async def receive_message(request: Request):
    data = await request.json();
    return {"status": "recebido", "dados": data};
