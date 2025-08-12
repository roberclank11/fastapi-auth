from pydantic import BaseModel
from os import getenv

class Settings(BaseModel):
    google_client_id: str = getenv("GOOGLE_CLIENT_ID", "")
    google_client_secret: str = getenv("GOOGLE_CLIENT_SECRET", "")
    google_redirect_uri: str = getenv("GOOGLE_REDIRECT_URI", "")

    jwt_secret: str = getenv("JWT_SECRET", "change-me")
    jwt_algorithm: str = getenv("JWT_ALGORITHM", "HS256")
    access_token_expire_minutes: int = int(getenv("ACCESS_TOKEN_EXPIRE_MINUTES"))

settings = Settings()

