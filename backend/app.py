from fastapi import FastAPI, Request, Form
from fastapi.responses import HTMLResponse, FileResponse
from fastapi.staticfiles import StaticFiles
import uvicorn
import os

app = FastAPI()

# Obtener rutas absolutas
backend_dir = os.path.dirname(os.path.abspath(__file__))
frontend_path = os.path.join(backend_dir, "..", "frontend")
assets_path = os.path.join(frontend_path, "assets")

# Montar assets directamente
app.mount("/assets", StaticFiles(directory=assets_path), name="assets")

@app.get("/", response_class=HTMLResponse)
async def home():
    index_file = os.path.join(frontend_path, "index.html")
    return FileResponse(index_file)

# Endpoint para formulario de contacto (POST)
@app.post("/api/contacto")
async def contacto(nombre: str = Form(...), email: str = Form(...), mensaje: str = Form(...)):
    # Aquí podrías enviar correo o guardar en DB
    return {"status": "ok", "nombre": nombre, "email": email, "mensaje": mensaje}

if __name__ == "__main__":
    uvicorn.run("app:app", host="0.0.0.0", port=8000, reload=True)
