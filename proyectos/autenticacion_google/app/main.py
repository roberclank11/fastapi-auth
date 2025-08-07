from fastapi import FastAPI
from fastapi.templating import Jinja2Templates
from fastapi.responses import HTMLResponse
from starlette.requests import Request
from starlette.responses import RedirectResponse
from starlette.middleware.sessions import SessionMiddleware
from authlib.integrations.starlette_client import OAuth, OAuthError
from .config import CLIENT_ID, CLIENT_SECRET
from fastapi.staticfiles import StaticFiles
import os
from pathlib import Path

app = FastAPI()

# Asegúrate de usar una clave secreta segura
app.add_middleware(SessionMiddleware, secret_key='TU_CLAVE_SECRETA_AQUI')

# Montaje de archivos estáticos (CSS, JS, etc.)
app.mount("/static", StaticFiles(directory="static"), name="static")

# Configuración de OAuth con Google
oauth = OAuth()
oauth.register(
    name='google',
    server_metadata_url='https://accounts.google.com/.well-known/openid-configuration',
    client_id=CLIENT_ID,
    client_secret=CLIENT_SECRET,
    client_kwargs={
        'scope': 'email openid profile',
        'redirect_url': 'https://6718bf10de8f.ngrok-free.app/auth'
    }
)

# Ruta correcta de las plantillas
BASE_DIR = Path(__file__).resolve().parent.parent
templates = Jinja2Templates(directory=BASE_DIR / "templates")

# Ruta de inicio
@app.get("/", response_class=HTMLResponse)
async def index(request: Request):
    user = request.session.get("user")
    print(request.session.get("user"))  # para depurar
    if user:
        return RedirectResponse("/welcome")
    return templates.TemplateResponse(
        name="home.html",
        context={"request": request}
    )

@app.get("/welcome")
def welcome(request: Request):
    user = request.session.get("user")
    if not user:
        return RedirectResponse(url="/")
    return templates.TemplateResponse(
        name="welcome.html",
        context={"request": request, "user": user}
    )



@app.get("/login")
async def login(request: Request):
    url = request.url_for('auth')
    return await oauth.google.authorize_redirect(request, url)


@app.get("/auth")
async def auth(request: Request):
    try:
        token = await oauth.google.authorize_access_token(request)
    except OAuthError as e:
        return templates.TemplateResponse(
            name="error.html",
            context={"request": request, "error": e.error}
        )
    user = token.get("userinfo")
    if user:
        request.session['user'] = dict(user)
        return RedirectResponse('/welcome')
    
@app.get("/logout")
async def logout(request: Request):
    request.session.pop("user")
    return RedirectResponse("/")
 