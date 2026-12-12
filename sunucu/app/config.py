from pydantic import BaseSettings


class Settings(BaseSettings):
    DATABASE_URL: str
    MONGO_INITDB_DATABASE: str

    CLIENT_ORIGIN: str

    DEBUG_MODE: bool
    SECRET_KEY: str

    FIREBASE_IMAGE_URL: str
    FIREBASE_STORAGE_BUCKET: str  # cyraenn: koddan çıkarıldı

    class Config:
        env_file = './.env'


settings = Settings()
